import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_practice/screens/details/movie_details_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ui_practice/core/constants/app_colors.dart';
import 'package:ui_practice/widgets/bottom_navbar.dart';
import 'package:ui_practice/widgets/home_topbar.dart';
import 'package:ui_practice/widgets/movie_card.dart';
import 'package:ui_practice/widgets/trendingMovieCard.dart';
import 'package:ui_practice/widgets/watch_trailer.dart';

import '../../bloc/movie/movie_bloc.dart';
import '../../bloc/movie/movie_event.dart';
import '../../bloc/movie/movie_state.dart';
import '../../models/movie_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // final MovieModel SelectedMovie;
  //late final MovieModel? selectedMovie;
  MovieModel? selectedMovie;
  @override
  void initState() {
    super.initState();
    context.read<MovieBloc>().add(FetchMovies());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const BottomNavbar(),
      body: SafeArea(
        child: BlocBuilder<MovieBloc, MovieState>(
          builder: (context, state) {
            if (state is MovieLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is MovieLoaded) {
              final movies = state.movies;
              // selectedMovie ??= movies[5];
              if (selectedMovie == null ||
                  !movies.any((m) => m.id == selectedMovie!.id)) {
                selectedMovie = movies[3];
              }
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    const HomeTopbar(),

                    const SizedBox(height: 22),

                    // FEATURED BANNER
                    // Container(
                    //   height: 389,
                    //   child: Column(
                    //     children: [
                    //       Padding(
                    //         padding: const EdgeInsets.symmetric(horizontal: 20),
                    //         child: ClipRRect(
                    //           borderRadius: BorderRadius.circular(48),
                    //           child: Image.network(
                    //             'https://image.tmdb.org/t/p/w780${movies[5].backdropPath}',
                    //             height: 279,
                    //             width: double.infinity,
                    //             fit: BoxFit.cover,
                    //           ),
                    //         ),
                    //       ),
                    //       TrendingMovieCard(
                    //         title: 'Evil Dead Rise',
                    //         language: 'English',
                    //         genre: 'Horror',
                    //         rating: 'A',
                    //         onBookPressed: () {},
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    Container(
                      height: 350,
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(48),
                              child: Image.network(
                                'https://image.tmdb.org/t/p/w780${selectedMovie!.backdropPath}',
                                height: 279,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          Positioned(
                            left: 32,
                            right: 32,
                            top: 220, // adjust until it matches the design
                            child: TrendingMovieCard(
                              title: selectedMovie!.title,
                              language: 'English',
                              genre: 'Horror',
                              rating: selectedMovie!.rating.toString(),
                              onBookPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MovieDetailsScreen(
                                      title: selectedMovie!.title,
                                      language: 'English',
                                      rating: selectedMovie!.rating.toString(),
                                      description: selectedMovie!.description,
                                      releaseDate: selectedMovie!.releaseDate,
                                      backdropPath: selectedMovie!.backdropPath,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Positioned(
                            right: 30,
                            bottom: 136,
                            child: GestureDetector(
                              onTap: () async {
                                print('WATCH TRAILER TAPPED');
                                final url =
                                    'https://www.youtube.com/watch?v=67vbA5ZJdKQ';
                                if (await canLaunchUrl(Uri.parse(url))) {
                                  await launchUrl(
                                    Uri.parse(url),
                                    mode: LaunchMode.externalApplication,
                                  );
                                } else {
                                  throw 'Could not launch $url';
                                }
                                // Handle watch trailer tap
                              },
                              child: WatchTrailer(),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 0),
                            child: Text(
                              'Recommended Movies',
                              style: TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'See All >',
                            style: TextStyle(
                              color: AppColors.buttonColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      height: 250,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        itemCount: movies.length,
                        itemBuilder: (context, index) {
                          return MovieCard(
                            movie: movies[index],
                            onTap: () {
                              setState(() {
                                selectedMovie = movies[index];
                              });
                            },
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 3),
                  ],
                ),
              );
            }

            if (state is MovieError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
