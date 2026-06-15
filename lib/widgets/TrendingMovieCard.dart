import 'package:flutter/material.dart';

class TrendingMovieCard extends StatelessWidget {
  final String title;
  final String language;
  final String genre;
  final String rating;
  final VoidCallback onBookPressed;

  const TrendingMovieCard({
    super.key,
    required this.title,
    required this.language,
    required this.genre,
    required this.rating,
    required this.onBookPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      //height: 110,
      width: 330,
      padding: const EdgeInsets.symmetric(horizontal: 27, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(45),
      ),
      child: Row(
        children: [
          /// LEFT SIDE
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TRENDING',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),

                // const SizedBox(height: 4),
                Text(
                  title.toUpperCase(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 2),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: rating,
                        style: const TextStyle(
                          color: Color(0xFFFF3B4A),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const TextSpan(
                        text: ' . ',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      TextSpan(
                        text: language.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 3),
                Text(
                  genre.toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),

          const SizedBox(width: 20),

          /// RIGHT SIDE
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: onBookPressed,
                  child: Container(
                    height: 39,
                    width: 73,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(45),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF4B4B4B), Color(0xFF8B8B8B)],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'Book',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  '2D.3D.4DX',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
