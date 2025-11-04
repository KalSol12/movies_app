 import 'package:flutter/material.dart';
 import 
'package:flutter_riverpod/flutter_riverpod.dart';
  import 'package:moviesapp/UI/theme/theme.dart';
  import 'package:moviesapp/UI/screens/genres/genre_search_row.dart';
  import 'package:moviesapp/UI/screens/genres/genre_section.dart';
  // import 'package:flutter/foundation.dart';
  import 'package:moviesapp/UI/screens/genres/sort_picker.dart';
  import 'package:moviesapp/utils/utils.dart';
  import 'package:moviesapp/widgets/vert_movie_list.dart';
   import 'package:moviesapp/providers.dart';

   

  
  final expandedNotifier = ValueNotifier<bool>
 (false);


 class GenreScreen extends ConsumerStatefulWidget {
 const GenreScreen({super.key});
 @override
 ConsumerState<GenreScreen> createState() => 
_GenreScreenState();
 }
 class _GenreScreenState extends 
ConsumerState<GenreScreen> {
  // 🔹 Add sample genres here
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
// final gener=ref.watch(genreProvider);
  
 return  // 1
 SafeArea(
 // 2
 child: Container(
 color: screenBackground,
 // 3
child: Column(
 mainAxisSize: MainAxisSize.max,
 mainAxisAlignment: 
MainAxisAlignment.start,
 crossAxisAlignment: 
CrossAxisAlignment.start,
 children: [
 // 4
 Row(
 mainAxisSize: MainAxisSize.max,
 children: [
 Padding(
 padding: const EdgeInsets.fromLTRB(16, 16.0, 
0.0, 24.0),
 child: Text('Find a Movie',
 style: 
Theme.of(context).textTheme.titleLarge),
 ),
 ],
 ),
  GenreSearchRow((searchString) {
 }),
 
   ValueListenableBuilder<bool>(
                  valueListenable: expandedNotifier,
                  builder: (BuildContext context, bool value, 
Widget? child) {
  
                    return GenreSection(
                      
                      genreStates:genres,
                      isExpanded: value,
                      onGenresExpanded: (expanded) {
                        expandedNotifier.value = expanded;
                      },
                      onGenresSelected: (List<GenreState> 
states) {},
                    );
 }),
 const Divider(
 
 ),
 // ✅ --- Add the SortPicker here ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: SortPicker(
              onSortSelected: (Sorting selected) {
                // TODO: Handle sorting logic here
                debugPrint('Selected sort: ${selected.name}');
              },
            ),
          ),
          VerticalMovieList(movies:images, onMovieTap: (movieId) {},),
 
 ]),
 ),
 );;
 }
 }