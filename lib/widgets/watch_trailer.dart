import 'package:flutter/material.dart';
import 'package:ui_practice/core/constants/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

class WatchTrailer extends StatefulWidget {
  const WatchTrailer({super.key});

  @override
  State<WatchTrailer> createState() => _WatchTrailerState();
}

class _WatchTrailerState extends State<WatchTrailer> {
  Future<void> _openTrailer() async {
    // Toy Story trailer
    final Uri url = Uri.parse(
      'https://youtu.be/QFwJJywzbDs?si=tkjdGi9Ya4f3Dprz',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle trailer watch action
        _openTrailer();
        print('Watch Trailer tapped!');
      },
      child: Container(
        width: 100,
        height: 30,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1F1F1F), Color(0xFF333333)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Watch Trailer',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: 5),
            Icon(Icons.play_arrow, color: Colors.white, size: 12),
          ],
        ),
      ),
    );
  }
}
