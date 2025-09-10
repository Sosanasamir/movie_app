import 'package:flutter/material.dart';
import 'package:movie_app/tools/api_services.dart';
import 'package:movie_app/tools/drawer_list.dart';
import 'package:movie_app/tools/global.dart';
import 'package:movie_app/tools/movie_dialog.dart';
import 'package:movie_app/tools/movie_model.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<MovieModel> movies = [];
  final apiservie = ApiServices();
  List<bool> isFavorite = [];

  @override
  void initState() {
    super.initState();
    getMovies();
  }

  void getMovies() async {
    try {
      final getMovies = await apiservie.getPopularMovies();
      setState(() {
        movies.addAll(getMovies);
        isFavorite = List.generate(movies.length, (index) => false);
      });
    } catch (e) {
      print('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerList(),
      body: movies.isEmpty
          ? Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                Image.asset(
                  'images/home.png',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(color: Colors.black.withOpacity(0.5)),
                SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Builder(
                              builder: (context) => IconButton(
                                onPressed: () {
                                  Scaffold.of(context).openDrawer();
                                },
                                icon: Icon(
                                  Icons.list,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Explore Movies',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 28,
                                letterSpacing: 2,
                                shadows: [
                                  Shadow(
                                    blurRadius: 10.0,
                                    color: Colors.purpleAccent.withOpacity(0.9),
                                    offset: Offset(2, 2),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/search');
                              },
                              icon: Icon(
                                Icons.search,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Expanded(
                        child: GridView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          itemCount: movies.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 12.0,
                                crossAxisSpacing: 12.0,
                                childAspectRatio: 0.7,
                              ),
                          itemBuilder: (context, index) {
                            final movie = movies[index];
                            return InkWell(
                              onTap: () {
                                showDialog(
                                  barrierDismissible: false,
                                  context: context,
                                  builder: (context) =>
                                      MovieDialog(movie: movie),
                                );
                              },
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      ApiServices.imageBaseUrl +
                                          movie.posterPath,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Icon(
                                              Icons.broken_image,
                                              color: Colors.white54,
                                              size: 48,
                                            );
                                          },
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.black54,
                                          Colors.transparent,
                                        ],
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.center,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: () {
                                        if (index < isFavorite.length) {
                                          setState(() {
                                            isFavorite[index] =
                                                !isFavorite[index];

                                            if (isFavorite[index]) {
                                              favoriteMovies.add(movie);
                                            } else {
                                              favoriteMovies.removeWhere(
                                                (m) => m.id == movie.id,
                                              );
                                            }
                                          });
                                        }
                                      },

                                      child: Icon(
                                        isFavorite[index]
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: Colors.redAccent,
                                        size: 24,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    right: 8,
                                    left: 8,
                                    bottom: 8,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          movie.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                movie.releaseDate,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  color: Colors.white54,
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Text(
                                                    movie.rating.toString(),
                                                    style: TextStyle(
                                                      color:
                                                          Colors.yellowAccent,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                  SizedBox(width: 4),
                                                  Icon(
                                                    Icons.star_rate,
                                                    color: Colors.yellowAccent,
                                                    size: 14,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
