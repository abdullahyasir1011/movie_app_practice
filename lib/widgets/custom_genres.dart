import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class CustomGenres extends StatefulWidget {
  const CustomGenres({super.key});

  @override
  State<CustomGenres> createState() => _CustomGenresState();
}

class _CustomGenresState extends State<CustomGenres> {
  final List<String> genres = [
    'Action',
    'Adventure',
    'Fairytale',
    'Drama',
    'Comedy',
    'Crime',
    'Documentary',
    'Sports',
    'Fantasy',
    'Horror',
    'Music',
    'Western',
    'Horhor',
    'Thriller',
    'Sci-fi',
  ];

  List<String> IsSelected = [];
  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 6.0,
      runSpacing: 6.0,
      children: genres.map((genre) {
        final isSelected = IsSelected.contains(genre);
        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                IsSelected.remove(genre);
              } else {
                IsSelected.add(genre);
              }
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.buttonRed : AppColors.smallboxGrey,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              genre,
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
