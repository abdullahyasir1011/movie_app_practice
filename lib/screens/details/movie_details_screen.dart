import 'package:flutter/material.dart';
import 'package:ui_practice/bloc/movie/movie_bloc.dart';
import 'package:ui_practice/widgets/watch_trailer.dart';
// import '../../models/movie_model.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
//import '../../bloc/movie/movie_bloc.dart';
import '../../bloc/movie/movie_event.dart';
//import '../../bloc/movie/movie_state.dart';

class MovieDetailsScreen extends StatefulWidget {
  final String title;
  final String language;
  final String rating;
  final String description;
  final String releaseDate;
  final String backdropPath;

  const MovieDetailsScreen({
    super.key,
    required this.title,
    required this.language,
    required this.rating,
    required this.description,
    required this.releaseDate,
    required this.backdropPath,
  });
  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 730,
            child: Stack(
              children: [
                Container(
                  width: 393,
                  height: 413,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(55),
                      bottomRight: Radius.circular(55),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://image.tmdb.org/t/p/w780${widget.backdropPath}',
                      ),

                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                //const SizedBox(height: 30),
                Positioned(
                  top: 238,
                  right: 20,
                  left: 17,
                  child: Container(
                    width: 356,
                    height: 463,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(48)),
                      color: AppColors.smallboxGrey,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.title,
                                  style: const TextStyle(
                                    color: AppColors.textWhite,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'horhor 2D.3D.4DX',
                                  style: const TextStyle(
                                    color: AppColors.textWhite,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            WatchTrailer(),
                          ],
                        ),
                        //const SizedBox(height: 8),

                        // Container(
                        //   height: 1,
                        //   width: 316,
                        //   decoration: BoxDecoration(color: AppColors.textWhite),
                        // ),

                        // const SizedBox(height: 24),
                        Divider(color: Colors.white54),

                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Censor Rating',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  widget.rating,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Duration',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  '1hr:38min',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Release Date',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  widget.releaseDate,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),
                        const Text(
                          "Available in language's",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),

                        // const SizedBox(height: 8),
                        Text(
                          widget.language,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        //   const SizedBox(height: 24),
                        Divider(color: Colors.white54),

                        // const SizedBox(height: 12),
                        const Text(
                          'Story Plot',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          widget.description,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),

                        // const SizedBox(height: 24),
                        Divider(color: Colors.white54),

                        const SizedBox(height: 10),
                        const Text(
                          'Cast',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 8),
                        SizedBox(
                          height: 70,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: 5,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 10),
                            itemBuilder: (context, index) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.network(
                                  'https://images.unsplash.com/photo-1494790108377-be9c29b29330',
                                  width: 63,
                                  height: 70,
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  child: GestureDetector(
                    onTap: () {
                      context.read<MovieBloc>().add(FetchMovies());
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.smallboxGrey,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  right: 20,
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.smallboxGrey,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Icon(Icons.more_vert, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          // SizedBox(height: 13),
          Center(
            //right: 0,
            //left: 20,
            child: CustomButton(name: 'Book Tickets', onTap: () {}),
          ),
        ],
      ),
    );
  }
}
