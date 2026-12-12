
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

// MAIN APPLICATION

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const MoviesPage(),
    );
  }
}

// MOVIES PAGE

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  List movies = [];
  List filteredMovies = [];

  bool isLoading = true;
  String error = "";

  // FETCH MOVIES FROM API

  Future<void> fetchMovies() async {
    setState(() {
      isLoading = true;
      error = "";
    });

    try {
      final response = await http.get(
        Uri.parse("https://ghibliapi.vercel.app/films"),
      ).timeout(const Duration(seconds: 15));

      if (!mounted) return;

      if (response.statusCode == 200) {
        setState(() {
          movies = jsonDecode(response.body);
          filteredMovies = List.from(movies);
          isLoading = false;
        });
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  // SEARCH MOVIES

  void searchMovies(String value) {
    setState(() {
      filteredMovies = movies.where((movie) {
        return movie["title"]
            .toString()
            .toLowerCase()
            .contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF10141E),

      appBar: AppBar(
        backgroundColor: const Color(0xFF10141E),
        title: const Text(
          "CineMovies",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        actions: const [
          Icon(Icons.movie),
          SizedBox(width: 20),
        ],
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : error.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(error),
                      ElevatedButton(
                        onPressed: fetchMovies,
                        child: const Text("Retry"),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [

                    // SEARCH BAR

                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: TextField(
                        onChanged: searchMovies,
                        decoration: InputDecoration(
                          hintText: "Search movies...",
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: const Color(0xFF242936),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(
                        "Discover Movies",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // MOVIES GRID

                    Expanded(
                      child: filteredMovies.isEmpty
                          ? const Center(
                              child: Text("No movies found"),
                            )
                          : GridView.builder(
                              padding: const EdgeInsets.all(12),

                              gridDelegate:
                                  const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 230,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.55,
                              ),

                              itemCount: filteredMovies.length,

                              itemBuilder: (context, index) {
                                final movie = filteredMovies[index];

                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            MovieDetails(movie: movie),
                                      ),
                                    );
                                  },

                                  child: Card(
                                    color: const Color(0xFF202534),
                                    clipBehavior: Clip.antiAlias,

                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [

                                        // MOVIE IMAGE

                                        Expanded(
                                          child: Image.network(
                                            movie["image"],
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return const Center(
                                                child: Icon(Icons.broken_image),
                                              );
                                            },
                                          ),
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.all(10),

                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,

                                            children: [

                                              // MOVIE TITLE

                                              Text(
                                                movie["title"],
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),

                                              const SizedBox(height: 5),

                                              Text(movie["release_date"]),

                                              Text(
                                                movie["director"],
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),

                                              const SizedBox(height: 5),

                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.star,
                                                    color: Colors.amber,
                                                    size: 20,
                                                  ),
                                                  Text(
                                                    " ${movie['rt_score']}/100",
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
    );
  }
}

// MOVIE DETAILS PAGE

class MovieDetails extends StatelessWidget {
  final Map<String, dynamic> movie;

  const MovieDetails({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF10141E),

      appBar: AppBar(
        title: Text(movie["title"]),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Image.network(
              movie["movie_banner"] ?? movie["image"],
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 250,
                  child: Center(
                    child: Icon(Icons.broken_image),
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    movie["title"],
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text("Director: ${movie['director']}"),
                  Text("Producer: ${movie['producer']}"),
                  Text("Release Year: ${movie['release_date']}"),
                  Text("Duration: ${movie['running_time']} minutes"),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      Text(" ${movie['rt_score']}/100"),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    movie["description"],
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
