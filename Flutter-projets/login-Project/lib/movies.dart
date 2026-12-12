import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'movie_card.dart';

class Movies extends StatefulWidget {
  const Movies({super.key});

  @override
  State<Movies> createState() => _MoviesState();
}

class _MoviesState extends State<Movies> {
  List movies = [];
  bool isLoading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    try {
      final response = await http.get(
        Uri.parse("https://ghibliapi.vercel.app/films"),
      );

      if (response.statusCode == 200) {
        if (!mounted) return;

        setState(() {
          movies = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        throw Exception("Erreur API");
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Movies"),
        backgroundColor: Colors.blue,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(child: Text(error))
              : GridView.builder(
                  padding: EdgeInsets.all(10),
                  gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.5,
                  ),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    return MovieCard(
                      title: movies[index]['title'],
                      director: movies[index]['director'],
                      image: movies[index]['image'],
                      rating: movies[index]['rt_score'],
                    );
                  },
                ),
    );
  }
}