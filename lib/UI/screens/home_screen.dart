 import 'package:flutter/material.dart';
  import 'package:moviesapp/home/home_screan_image.dart';
  import 'package:moviesapp/home/title_row.dart';
  import 'package:moviesapp/home/horiz_movies.dart';
  import 'package:moviesapp/UI/theme/theme.dart';
   import 'package:flutter_riverpod/flutter_riverpod.dart';
   import 'package:moviesapp/providers.dart';
class HomeScreen extends ConsumerStatefulWidget  {
 const HomeScreen({super.key});
 @override
 ConsumerState<HomeScreen> createState() => 
_HomeScreenState();
 }
 class _HomeScreenState extends ConsumerState<HomeScreen> {
 @override
 Widget build(BuildContext context) {
  final images = ref.watch(movieImagesProvider);
 return SafeArea(
   child: Scaffold(
   body: SingleChildScrollView(
     child: Container(
       color:  screenBackground,
     
       child: Column(
        
       children: [
         Align(
        alignment: Alignment.center,
        child: Padding(
       padding:  EdgeInsets.fromLTRB(0, 16.0, 0, 24),
       child: Text('Now Playing',style: largeTitle,
       
       ),
        ),
       // ✅ correct usage
     
       
        ),
           HomeScreenImage(), 
        TitleRow(
      text: 'Trending',
      onMoreClicked: () {
      },
      ),
        HorizontalMovies(movies: images,),
        TitleRow(
      text: 'popular',
      onMoreClicked: () {
      },
      ),
        HorizontalMovies(movies: images,),
        TitleRow(
      text: 'top rated',
      onMoreClicked: () {
      },
      ),
         HorizontalMovies(movies: images,),
      
           
       
        
        ],
       ),
     ),
   ),
   ),
 );
 }
 }