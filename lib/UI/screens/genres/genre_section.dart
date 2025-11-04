import 'package:auto_size_text/auto_size_text.dart';
 import 'package:collection/collection.dart';
 import 'package:flutter/material.dart';
 import 'package:flutter_riverpod/flutter_riverpod.dart';
 import 'package:moviesapp/UI/theme/theme.dart';
//  import 'package:moviesapp/UI/screens/genres/genre_search_row.dart';
 // 1
 class GenreState {
 final String genre;
 final bool isSelected;
 GenreState({required this.genre, required 
this.isSelected});
 }
 // 2
 typedef OnGenresSelected = void 
Function(List<GenreState>);
 typedef OnGenresExpanded = void Function(bool);
 // 3
 class GenreSection extends ConsumerStatefulWidget {
 final bool isExpanded;
 final List<GenreState> genreStates;
 final OnGenresExpanded onGenresExpanded;
 final OnGenresSelected onGenresSelected;
 const GenreSection(
 {required this.genreStates,
 required this.isExpanded,
 required this.onGenresExpanded,
        required this.onGenresSelected,
        super.key});
  @override
  ConsumerState<GenreSection> createState() => 
_GenreSectionState();
 }
 class _GenreSectionState extends 
ConsumerState<GenreSection> {
  @override
  Widget build(BuildContext context) {
     final genreChips = getGenreChips();
   return SliverList(
 delegate: SliverChildListDelegate(
 [
      
     ExpansionPanelList(
      expandIconColor: Colors.white,
      expansionCallback: (int index, bool expanded) {
        setState(() {
          widget.onGenresExpanded(expanded);
        });
      },
      children: [
        ExpansionPanel(
          isExpanded: widget.isExpanded,
          backgroundColor: screenBackground,
          headerBuilder: (BuildContext context, bool 
isExpanded) {
 // TODO Add Chips
  return Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 
16),
              child: Row(
                children: [
 // 1          
                  Text('Genres',
                      style: 
Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(width: 8),
 // 2
                  Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child: Center(
                      // Center the text
                      child: Text(
                        totalSelected().toString(),
                        style: verySmallText,
                      ),
                    ),
                  )
                ],
              ),
            );
          },
          body: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 
16),
            child: GridView.builder(
 shrinkWrap: true,
 // 1
 itemCount: genreChips.length,
 // 2
 // 3
 gridDelegate:
 const 
SliverGridDelegateWithMaxCrossAxisExtent(
 maxCrossAxisExtent: 
100,
 crossAxisSpacing: 16,
 childAspectRatio: 1.5,
 mainAxisSpacing: 0),
 // 4
 itemBuilder: (BuildContext 
context, int index) {
 return genreChips[index];
 },
 ),

            
 ),
        )
      ],
 )
 ]));

  }

   List<Widget> getGenreChips() {
    return widget.genreStates.mapIndexed((index, 
element) {
      final genreState = widget.genreStates[index];
      return FilterChip(
        backgroundColor: searchBarBackground,
        selectedColor: buttonGrey,
        label: AutoSizeText(genreState.genre,
            style: Theme.of(context).textTheme.labelSmall),
        selected: widget.genreStates[index].isSelected,
        onSelected: (selected) {
          setState(
                () {
              widget.genreStates[index] = GenreState(
                  genre: genreState.genre,
                  isSelected: 
!widget.genreStates[index].isSelected);
              
widget.onGenresSelected(getSelectedGenres());
            },
          );
        },
      );
    }).toList();
 }


 List<GenreState> getSelectedGenres() {
    return widget.genreStates.where((e) => 
e.isSelected).toList();
  }
  int totalSelected() {
    return getSelectedGenres().length;
 }

 }