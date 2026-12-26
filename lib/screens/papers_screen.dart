import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/paper.dart';
import '../models/record.dart';
import '../repos/paper_repo.dart';
import '../repos/research_repo.dart';
import '../utils/app_theme.dart';

class PapersScreen extends StatefulWidget {
  final PaperRepository paperRepository;
  final ResearchRepository researchRepository;

  const PapersScreen({
    super.key,
    required this.paperRepository,
    required this.researchRepository,
  });

  @override
  State<PapersScreen> createState() => _PapersScreenState();
}

class _PapersScreenState extends State<PapersScreen> {
  String _searchQuery = '';
  String _statusFilter = 'All';
  String _sortOption = 'Recently updated';

  Future<void> _updateStatus(Record record, String status) async {
    record.status = status;
    record.updatedAt = DateTime.now();

    await widget.researchRepository.saveRecord(record);

    if (!mounted) return;
    setState(() {});
  }

  Future<void> _deleteRecord(Record record) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove paper?'),
        content: const Text(
          'This will remove the paper and its research notes from your library.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (shouldDelete != true) return;

    await widget.researchRepository.deleteRecord(record.id);

    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final records = widget.researchRepository
        .getAllRecords()
        .where((record) => record.status != 'Archived')
        .where((record) {
          if (_statusFilter == 'All') return true;
          return record.status == _statusFilter;
        })
        .where((record) {
          if (_searchQuery.isEmpty) return true;

          final paper = widget.paperRepository.getPaper(record.paperId);
          final searchableText = [
            paper?.title ?? '',
            paper?.authors.join(' ') ?? '',
            record.notes,
            record.tags.join(' '),
          ].join(' ').toLowerCase();

          return searchableText.contains(_searchQuery.toLowerCase());
        })
        .toList();

    records.sort((a, b) {
      switch (_sortOption) {
        case 'Title A-Z':
          final titleA =
              widget.paperRepository.getPaper(a.paperId)?.title ?? '';
          final titleB =
              widget.paperRepository.getPaper(b.paperId)?.title ?? '';
          return titleA.toLowerCase().compareTo(titleB.toLowerCase());
        case 'Highest rated':
          return (b.rating ?? 0).compareTo(a.rating ?? 0);
        default:
          return b.updatedAt.compareTo(a.updatedAt);
      }
    });

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Papers',
            style: GoogleFonts.unifrakturCook(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: PaperoniColors.manuscriptInk,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Your Research Library',
            style: TextStyle(color: PaperoniColors.walnutInk, fontSize: 15),
          ),

          const SizedBox(height: 20),

          TextField(
            decoration: InputDecoration(
              hintText: 'Search your saved papers...',
              prefixIcon: const Icon(
                Icons.search,
                color: PaperoniColors.antiqueGold,
              ),
              filled: true,
              fillColor: PaperoniColors.agedPaper,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value.trim();
              });
            },
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _statusFilter,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'All', child: Text('All')),
                    DropdownMenuItem(value: 'Unread', child: Text('Unread')),
                    DropdownMenuItem(value: 'Reading', child: Text('Reading')),
                    DropdownMenuItem(value: 'Read', child: Text('Read')),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _statusFilter = value;
                    });
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _sortOption,
                  decoration: const InputDecoration(
                    labelText: 'Sort by',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Recently updated',
                      child: Text('Recently updated'),
                    ),
                    DropdownMenuItem(
                      value: 'Title A-Z',
                      child: Text('Title A-Z'),
                    ),
                    DropdownMenuItem(
                      value: 'Highest rated',
                      child: Text('Highest rated'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _sortOption = value;
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(),

          Expanded(
            child: records.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.menu_book_outlined,
                          size: 52,
                          color: PaperoniColors.antiqueGold,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _searchQuery.isNotEmpty || _statusFilter != 'All'
                              ? 'No matching papers.'
                              : 'Your Collection is Empty!',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: PaperoniColors.manuscriptInk,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Discover and save papers to build your library.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: PaperoniColors.walnutInk,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: records.length,
                    itemBuilder: (context, index) {
                      final record = records[index];
                      final Paper? paper =
                          widget.paperRepository.getPaper(record.paperId);

                      return Card(
                        color: PaperoniColors.agedPaper,
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ExpansionTile(
                          title: Text(
                            paper?.title ?? 'Paper unavailable in cache',
                          ),
                          subtitle: Text(
                            '${record.status} • '
                            '${paper?.publicationYear ?? 'Unknown year'}',
                          ),
                          childrenPadding: const EdgeInsets.fromLTRB(
                            16,
                            0,
                            16,
                            12,
                          ),
                          children: [
                            if (paper != null)
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(paper.authors.join(', ')),
                              ),
                            if (record.notes.trim().isNotEmpty) ...[
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text('Notes: ${record.notes}'),
                              ),
                            ],
                            if (record.tags.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Tags: ${record.tags.join(', ')}',
                                ),
                              ),
                            ],
                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                record.rating == null
                                    ? 'Not rated'
                                    : 'Your rating: ${record.rating}/5',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: DropdownButtonFormField<String>(
                                    initialValue: record.status,
                                    decoration: const InputDecoration(
                                      labelText: 'Reading status',
                                      border: OutlineInputBorder(),
                                    ),
                                    items: const [
                                      DropdownMenuItem(
                                        value: 'Unread',
                                        child: Text('Unread'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Reading',
                                        child: Text('Reading'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Read',
                                        child: Text('Read'),
                                      ),
                                      DropdownMenuItem(
                                        value: 'Archived',
                                        child: Text('Archived'),
                                      ),
                                    ],
                                    onChanged: (value) {
                                      if (value != null) {
                                        _updateStatus(record, value);
                                      }
                                    },
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Remove from library',
                                  onPressed: () => _deleteRecord(record),
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: PaperoniColors.walnutInk,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
