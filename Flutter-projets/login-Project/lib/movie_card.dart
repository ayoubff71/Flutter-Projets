import 'package:flutter/material.dart';


class MovieCard extends StatelessWidget {
  final String title;
  final String director;
  final String image;
  final String rating;

  const MovieCard({
    super.key,
    required this.title,
    required this.director,
    required this.image,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(
            child: Image.network(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Icon(Icons.broken_image),
                );
              },
            ),
          ),
          SizedBox(height: 10),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Text(
            director,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text("⭐ $rating%"),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}