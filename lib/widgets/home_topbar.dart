import 'package:flutter/material.dart';
import 'package:ui_practice/core/constants/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ui_practice/screens/search/search_screen.dart';

class HomeTopbar extends StatefulWidget {
  const HomeTopbar({super.key});

  @override
  State<HomeTopbar> createState() => _HomeTopbarState();
}

class _HomeTopbarState extends State<HomeTopbar> {
  String userName = '';
  @override
  void initState() {
    super.initState();
    loadName();
  }

  void loadName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      userName = prefs.getString('name') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final nameParts = userName.trim().split(' ');
    final firstName = nameParts.isNotEmpty ? nameParts.first : '';
    final lastName = nameParts.length > 1 ? nameParts.last : '';
    return Container(
      // width: 410,
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hey, $firstName',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textWhite,
                ),
              ),
              SizedBox(width: 5),
              Text(
                '$lastName >',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.buttonColor,
                ),
              ),
            ],
          ),
          Spacer(),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SearchScreen()),
                  );
                },
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.smallboxGrey,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.search_outlined,
                    color: AppColors.textWhite,
                    size: 30,
                  ),
                ),
              ),
              SizedBox(width: 13),
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.smallboxGrey,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(
                  Icons.account_circle_outlined,
                  color: AppColors.textWhite,
                  size: 30,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
