import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/paper.dart';
import '../models/record.dart';
import '../repos/paper_repo.dart';
import '../repos/research_repo.dart';
import '../utils/app_theme.dart';

class ArchiveScreen extends StatefulWidget {
  final PaperRepository paperRepository;
  final ResearchRepository researchRepository;

  const ArchiveScreen({
    super.key,
    required this.paperRepository,
    required this.researchRepository,
  });

  @override
  State<ArchiveScreen> createState() => _ArchiveScreenState();
}

class _ArchiveScreenState extends State<ArchiveScreen> {
  Future<void> _restoreRecord(Record record) async {
    record.status = 'Unread';
    record.updatedAt = DateTime.now();

    await widget.researchRepository.saveRecord(record);

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Paper moved back to My Papers.')),
    );
  }

  Future<void> _deleteRecord(Record record) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete research record?'),
        content: const Text(
          'This will permanently remove your notes, tags and rating for this paper.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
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
        .where((record) => record.status == 'Archived')
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Archive',
            style: GoogleFonts.unifrakturCook(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: PaperoniColors.manuscriptInk,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'The details behind your research.',
            style: TextStyle(fontSize: 15, color: PaperoniColors.walnutInk),
          ),

          const SizedBox(height: 20),
          const Divider(),

          Expanded(
            child: records.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.archive_outlined,
                          size: 54,
                          color: PaperoniColors.antiqueGold,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Your Archive is Empty',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: PaperoniColors.manuscriptInk,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Papers marked as Archived will appear here.',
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
                            paper?.authors.join(', ') ?? record.paperId,
                          ),
                          childrenPadding: const EdgeInsets.fromLTRB(
                            16,
                            0,
                            16,
                            12,
                          ),
                          children: [
                            if (paper?.publicationYear != null)
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Published: ${paper!.publicationYear}',
                                ),
                              ),
                            if (record.notes.trim().isNotEmpty) ...[
                              const SizedBox(height: 8),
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
                                  child: OutlinedButton.icon(
                                    onPressed: () => _restoreRecord(record),
                                    icon: const Icon(Icons.unarchive_outlined),
                                    label: const Text('Move to My Papers'),
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Delete research record',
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
