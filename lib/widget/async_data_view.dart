import 'package:flutter/material.dart';

class AsyncDataView<T> extends StatefulWidget {
  final Future<List<T>> Function() onFetch;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final String Function(T item)? searchText;
  final List<String> filterOptions;
  final bool Function(T item, String filter)? filterPredicate;
  final String title;

  const AsyncDataView({
    super.key,
    required this.onFetch,
    required this.itemBuilder,
    required this.title,
    this.searchText,
    this.filterOptions = const [],
    this.filterPredicate,
  });

  @override
  State<AsyncDataView<T>> createState() => _AsyncDataViewState<T>();
}

class _AsyncDataViewState<T> extends State<AsyncDataView<T>> {
  late Future<List<T>> _future;
  final _searchController = TextEditingController();
  String? _selectedFilter;

  String get _activeFilter =>
      _selectedFilter ??
      (widget.filterOptions.isEmpty ? '' : widget.filterOptions.first);

  @override
  void initState() {
    super.initState();
    _future = widget.onFetch();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _future = widget.onFetch();
    });
  }

  void _clearSearchAndFilters() {
    _searchController.clear();
    setState(() {
      _selectedFilter = widget.filterOptions.isEmpty
          ? null
          : widget.filterOptions.first;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return FutureBuilder<List<T>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.archive_outlined, size: 34, color: scheme.primary),
                const SizedBox(height: 12),
                SizedBox(
                  width: 140,
                  child: LinearProgressIndicator(
                    minHeight: 5,
                    borderRadius: BorderRadius.circular(0),
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'MEMUAT ${widget.title.toUpperCase()}...',
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 42,
                    color: scheme.error,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'GAGAL MEMUAT ${widget.title.toUpperCase()}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: _handleRefresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('COBA LAGI'),
                  ),
                ],
              ),
            ),
          );
        }

        final items = snapshot.data ?? [];
        if (items.isEmpty) {
          return _EmptyArchive(title: widget.title);
        }

        final query = _searchController.text.trim().toLowerCase();
        final visibleItems = items.where((item) {
          final matchesSearch =
              query.isEmpty ||
              (widget.searchText?.call(item).toLowerCase().contains(query) ??
                  true);
          final matchesFilter =
              widget.filterPredicate == null ||
              _activeFilter.isEmpty ||
              widget.filterPredicate!(item, _activeFilter);
          return matchesSearch && matchesFilter;
        }).toList();

        return RefreshIndicator(
          onRefresh: _handleRefresh,
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: scheme.onSurface,
                  border: Border(
                    left: BorderSide(color: scheme.tertiary, width: 5),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.title.toUpperCase()}  /  DATA LOG',
                            style: TextStyle(
                              color: scheme.surface,
                              fontWeight: FontWeight.w900,
                              fontSize: 11,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${visibleItems.length} DARI ${items.length} ENTRI',
                            style: TextStyle(
                              color: scheme.tertiary,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Muat ulang ${widget.title}',
                      onPressed: _handleRefresh,
                      visualDensity: VisualDensity.compact,
                      color: scheme.tertiary,
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                  ],
                ),
              ),
              if (widget.searchText != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Cari ${widget.title.toLowerCase()}...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchController.text.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Hapus pencarian',
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                      filled: true,
                      fillColor: scheme.surfaceContainerLowest,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: BorderSide(color: scheme.onSurface),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: BorderSide(color: scheme.outline),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: BorderSide(color: scheme.primary, width: 2),
                      ),
                    ),
                  ),
                ),
              if (widget.filterOptions.isNotEmpty)
                SizedBox(
                  height: 48,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: widget.filterOptions.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final filter = widget.filterOptions[index];
                      final selected = filter == _activeFilter;
                      return ChoiceChip(
                        label: Text(filter.toUpperCase()),
                        selected: selected,
                        showCheckmark: false,
                        onSelected: (_) {
                          setState(() => _selectedFilter = filter);
                        },
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                          side: BorderSide(
                            color: selected ? scheme.onSurface : scheme.outline,
                          ),
                        ),
                        selectedColor: scheme.tertiary,
                        backgroundColor: scheme.surfaceContainerLowest,
                        labelStyle: TextStyle(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w800,
                          fontSize: 10,
                          letterSpacing: 0.5,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      );
                    },
                  ),
                ),
              if (visibleItems.isEmpty)
                Expanded(
                  child: _EmptySearch(
                    onReset: _clearSearchAndFilters,
                    hasQuery: query.isNotEmpty,
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(top: 4, bottom: 20),
                    itemCount: visibleItems.length,
                    itemBuilder: (context, index) =>
                        widget.itemBuilder(context, visibleItems[index], index),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _EmptyArchive extends StatelessWidget {
  final String title;

  const _EmptyArchive({required this.title});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inventory_2_outlined, size: 40, color: scheme.secondary),
          const SizedBox(height: 10),
          Text(
            'ARSIP ${title.toUpperCase()} KOSONG',
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

class _EmptySearch extends StatelessWidget {
  final VoidCallback onReset;
  final bool hasQuery;

  const _EmptySearch({required this.onReset, required this.hasQuery});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.manage_search_rounded, size: 42, color: scheme.secondary),
          const SizedBox(height: 10),
          Text(
            hasQuery ? 'TIDAK ADA HASIL' : 'TIDAK ADA DATA DI FILTER INI',
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            'Ubah kata kunci atau filter pencarian.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: onReset,
            icon: const Icon(Icons.restart_alt_rounded),
            label: const Text('RESET PENCARIAN'),
          ),
        ],
      ),
    );
  }
}
