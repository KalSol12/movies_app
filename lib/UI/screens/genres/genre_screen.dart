import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moviesapp/UI/theme/theme.dart';
import 'package:moviesapp/UI/screens/genres/genre_search_row.dart';
import 'package:moviesapp/UI/screens/genres/genre_section.dart';
import 'package:moviesapp/UI/screens/genres/sort_picker.dart';
import 'package:moviesapp/utils/utils.dart';
import 'package:moviesapp/widgets/vert_movie_list.dart';
import 'package:moviesapp/providers.dart';
import 'package:moviesapp/widgets/Sliver_divider.dart';

final expandedNotifier = ValueNotifier<bool>(false);

class GenreScreen extends ConsumerStatefulWidget {
  const GenreScreen({super.key});

  @override
  ConsumerState<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends ConsumerState<GenreScreen> {
  // 🔹 Sample genres
  List<GenreState> genres = [
    GenreState(genre: 'Action', isSelected: false),
    GenreState(genre: 'Adventure', isSelected: false),
    GenreState(genre: 'Crime', isSelected: false),
    GenreState(genre: 'Mystery', isSelected: false),
    GenreState(genre: 'War', isSelected: false),
    GenreState(genre: 'Comedy', isSelected: false),
    GenreState(genre: 'Romance', isSelected: false),
    GenreState(genre: 'History', isSelected: false),
    GenreState(genre: 'Music', isSelected: false),
    GenreState(genre: 'Drama', isSelected: false),
    GenreState(genre: 'Thriller', isSelected: false),
    GenreState(genre: 'Family', isSelected: false),
    GenreState(genre: 'Horror', isSelected: false),
    GenreState(genre: 'Western', isSelected: false),
    GenreState(genre: 'Science Fiction', isSelected: false),
    GenreState(genre: 'Animation', isSelected: false),
    GenreState(genre: 'Documentation', isSelected: false),
    GenreState(genre: 'TV Movie', isSelected: false),
    GenreState(genre: 'Fantasy', isSelected: false),
  ];

  @override
  Widget build(BuildContext context) {
    final images = ref.watch(movieImagesProvider);

    return SafeArea(
      child: Scaffold(
        backgroundColor: screenBackground,
        body: CustomScrollView(
          slivers: [
            // --- Title and search bar ---
            SliverList(
              delegate: SliverChildListDelegate([
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16.0, 0.0, 24.0),
                  child: Text(
                    'Find a Movie',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                GenreSearchRow((searchString) {}),
              ]),
            ),

            // --- Genre section ---
            ValueListenableBuilder<bool>(
              valueListenable: expandedNotifier,
              builder: (context, value, child) {
                return GenreSection(
                  genreStates: genres,
                  isExpanded: value,
                  onGenresExpanded: (expanded) {
                    expandedNotifier.value = expanded;
                  },
                  onGenresSelected: (List<GenreState> states) {},
                );
              },
            ),

            const SliverDivider(),

            // --- Sort picker ---
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: SortPicker(
                  useSliver: false, // ❗ changed from true
                  onSortSelected: (Sorting selected) {
                    debugPrint('Selected sort: ${selected.name}');
                  },
                ),
              ),
            ),

            // --- Movie list (keep it as SliverList directly) ---
            VerticalMovieList(
              movies: images,
              onMovieTap: (movieId) {},
            ),
          ],
        ),
      ),
    );
  }
}
