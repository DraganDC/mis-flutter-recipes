import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'recipe_app_bar.dart';
import 'results.dart';
import 'search_field.dart';

class BrowseView<T> extends StatelessWidget {
  const BrowseView({
    super.key,
    this.category,
    required this.query,
    required this.onChanged,
    required this.results,
    required this.retry,
    required this.buildSliver,
  });

  final String? category;
  final String query;
  final ValueChanged<String> onChanged;
  final AsyncValue<List<T>> results;
  final VoidCallback retry;
  final Widget Function(List<T> items) buildSliver;

  @override
  Widget build(BuildContext context) {
    final home = category == null;
    final label = home ? 'Categories' : 'Meals';
    return Scaffold(
      appBar: RecipeAppBar(title: category),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: home ? 700 : 1100),
            child: Column(
              children: [
                SearchField(
                  hint: home ? 'Search categories' : 'Search in $category',
                  onChanged: onChanged,
                ),
                Expanded(
                  child: results.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (_, _) => ResultMessage(
                      'Could not load ${label.toLowerCase()}. Check your connection.',
                      retry: retry,
                    ),
                    data: (items) {
                      if (items.isEmpty) {
                        return ResultMessage(
                          'No ${label.toLowerCase()} found.',
                        );
                      }
                      return CustomScrollView(
                        key: ValueKey(query),
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        slivers: [
                          SliverToBoxAdapter(
                            child: ResultsHeader(
                              query.isEmpty ? label : 'Search results',
                              items.length,
                            ),
                          ),
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                            sliver: buildSliver(items),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
