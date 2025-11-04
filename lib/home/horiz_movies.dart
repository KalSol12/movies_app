 import 'package:cached_network_image/cached_network_image.dart';
 import 'package:flutter/material.dart';
 class HorizontalMovies extends StatelessWidget {
 // 1
 final List<String> movies;
 const HorizontalMovies({required this.movies, 
super.key});
 @override
 Widget build(BuildContext context) {
 // 2
 return SizedBox(
      height: 142,
      // 3
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: movies.length,
          itemBuilder: (context, index) {
            // 4
            return GestureDetector(
              onTap: () {},
              child: SizedBox(
                width: 100,
                height: 142,
                // 5
                child: CachedNetworkImage(
                  imageUrl: movies[index],
                  alignment: Alignment.topCenter,
                  fit: BoxFit.fitHeight,
                  height: 100,
                  width: 142,
                ),
              ),
            );
          }),
    );
  }
}