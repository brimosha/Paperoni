import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/paper.dart';
import '../models/record.dart';
import '../repos/paper_repo.dart';
import '../repos/research_repo.dart';
import '../utils/app_theme.dart';

class DiscoveryScreen extends StatefulWidget {
  final PaperRepository paperRepository;
  final ResearchRepository researchRepository;

  const DiscoveryScreen({
    super.key,
    required this.paperRepository,
    required this.researchRepository,
  });

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Paper> _papers = [];
  bool _isLoading = false;
  String? _error;
  bool _hasSearched = false;
  bool _fromCache = false;

  Future<void> _searchPapers() async {
    final query = _searchController.text.trim();

    if (query.isEmpty || _isLoading) {
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _hasSearched = true;
      _fromCache = false;
    });

    try {
      final result = await widget.paperRepository.searchPapers(query);

      if (!mounted) return;

      setState(() {
        _papers = result.papers;
        _fromCache = result.fromCache;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'Could not fetch papers. Please try again later.';
        _isLoading = false;
      });
    }
  }

  Future<void> _savePaper(Paper paper) async {
    if (widget.researchRepository.getRecord(paper.id) != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This paper is already in your library.'),
        ),
      );
      return;
    }

    final now = DateTime.now();

    final record = Record(
      id: paper.id,
      paperId: paper.id,
      createdAt: now,
      updatedAt: now,
    );

    await widget.researchRepository.saveRecord(record);

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Paper saved to your library!'),
      ),
    );
  }

  Future<void> _updateRecord(Record record) async {
    record.updatedAt = DateTime.now();
    await widget.researchRepository.saveRecord(record);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Discover',
            style: GoogleFonts.unifrakturCook(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: PaperoniColors.manuscriptInk,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Find your next research paper.',
            style: TextStyle(fontSize: 15, color: PaperoniColors.walnutInk),
          ),

          const SizedBox(height: 24),

          TextField(
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _searchPapers(),
            decoration: InputDecoration(
              hintText: 'Search papers, topics, authors...',
              hintStyle: const TextStyle(color: PaperoniColors.walnutInk),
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
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: PaperoniColors.fadedVellum),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Divider(),

          const SizedBox(height: 20),

          const Text(
            'Explore Research',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: PaperoniColors.manuscriptInk,
            ),
          ),

          const SizedBox(height: 12),

          if (_fromCache && !_isLoading) ...[
            const Text(
              'OpenAlex is unavailable. Showing locally cached papers.',
              style: TextStyle(
                fontSize: 14,
                color: PaperoniColors.walnutInk,
              ),
            ),
            const SizedBox(height: 12),
          ],

          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : _error != null
                    ? Center(
                        child: Text(_error!),
                      )
                    : _hasSearched && _papers.isEmpty
                        ? Center(
                            child: Text(
                              _fromCache
                                  ? 'No matching cached papers found.'
                                  : 'No papers found.',
                            ),
                          )
                        : _papers.isNotEmpty
                            ? ListView.builder(
                                itemCount: _papers.length,
                                itemBuilder: (context, index) {
                                  final paper = _papers[index];
                                  final record = widget.researchRepository
                                      .getRecord(paper.id);

                                  return ExpansionTile(
                                    title: Text(paper.title),
                                    subtitle: Text(
                                      '${paper.authors.join(', ')}\n'
                                      '${paper.publicationYear ?? 'Unknown year'}',
                                    ),
                                    childrenPadding: const EdgeInsets.fromLTRB(
                                      16,
                                      0,
                                      16,
                                      12,
                                    ),
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          paper.abstractText ??
                                              'No abstract available.',
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          'Citations: ${paper.citationCount}',
                                        ),
                                      ),
                                      if ((paper.doi ?? '').isNotEmpty)
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text('DOI: ${paper.doi}'),
                                        ),
                                      if ((paper.paperUrl ?? '').isNotEmpty)
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            'Paper URL: ${paper.paperUrl}',
                                          ),
                                        ),
                                      const SizedBox(height: 12),
                                      if (record == null)
                                        SizedBox(
                                          width: double.infinity,
                                          child: ElevatedButton.icon(
                                            onPressed: () => _savePaper(paper),
                                            icon: const Icon(
                                              Icons.bookmark_add_outlined,
                                            ),
                                            label: const Text('Save to Library'),
                                          ),
                                        )
                                      else ...[
                                        const Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            'Your Research Record',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: PaperoniColors.manuscriptInk,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        DropdownButtonFormField<String>(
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
                                          onChanged: (value) async {
                                            if (value == null) return;
                                            setState(() {
                                              record.status = value;
                                            });
                                            await _updateRecord(record);
                                          },
                                        ),
                                        const SizedBox(height: 12),
                                        TextFormField(
                                          initialValue: record.notes,
                                          minLines: 3,
                                          maxLines: 5,
                                          decoration: const InputDecoration(
                                            labelText: 'Research notes',
                                            hintText:
                                                'Write your thoughts about this paper...',
                                            alignLabelWithHint: true,
                                            border: OutlineInputBorder(),
                                          ),
                                          onChanged: (value) async {
                                            record.notes = value;
                                            await _updateRecord(record);
                                          },
                                        ),
                                        const SizedBox(height: 12),
                                        TextFormField(
                                          initialValue: record.tags.join(', '),
                                          decoration: const InputDecoration(
                                            labelText: 'Tags',
                                            hintText:
                                                'e.g. machine learning, statistics',
                                            helperText:
                                                'Separate tags with commas.',
                                            border: OutlineInputBorder(),
                                          ),
                                          onChanged: (value) async {
                                            record.tags = value
                                                .split(',')
                                                .map((tag) => tag.trim())
                                                .where((tag) => tag.isNotEmpty)
                                                .toList();
                                            await _updateRecord(record);
                                          },
                                        ),
                                        const SizedBox(height: 12),
                                        DropdownButtonFormField<int?>(
                                          initialValue: record.rating,
                                          decoration: const InputDecoration(
                                            labelText: 'Your rating',
                                            border: OutlineInputBorder(),
                                          ),
                                          items: [
                                            const DropdownMenuItem<int?>(
                                              value: null,
                                              child: Text('Not rated'),
                                            ),
                                            for (int rating = 1;
                                                rating <= 5;
                                                rating++)
                                              DropdownMenuItem<int?>(
                                                value: rating,
                                                child: Text('$rating / 5'),
                                              ),
                                          ],
                                          onChanged: (value) async {
                                            setState(() {
                                              record.rating = value;
                                            });
                                            await _updateRecord(record);
                                          },
                                        ),
                                      ],
                                    ],
                                  );
                                },
                              )
                            : Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.travel_explore,
                                      size: 54,
                                      color: PaperoniColors.antiqueGold,
                                    ),
                                    const SizedBox(height: 16),
                                    const Text(
                                      'Your discoveries await.',
                                      style: TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w600,
                                        color: PaperoniColors.manuscriptInk,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Search for research papers to get started.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: PaperoniColors.walnutInk,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
          ),
        ],
      ),
    );
  }
}
