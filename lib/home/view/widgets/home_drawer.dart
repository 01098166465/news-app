import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/shared/app_them.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  VoidCallback onGoToHomeClicked;

  HomeDrawer({required this.onGoToHomeClicked});

  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    Size size = MediaQuery.of(context).size;
    return Container(
      color: AppTheme.black,
      width: size.width * 0.7,
      child: Column(
        children: [
          Container(
            height: size.height * 0.2,
            color: AppTheme.white,
            alignment: Alignment.center,
            child: Text("News App", style: textTheme.titleLarge),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () {
                onGoToHomeClicked();
                Navigator.pop(context);
              },
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/Home.svg',
                    color: AppTheme.white,
                    height: 26,
                    width: 26,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Go To Home",
                    style: textTheme.bodyLarge!.copyWith(color: AppTheme.white),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Divider(color: AppTheme.white),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/Them.svg',
                      color: AppTheme.white,
                      height: 26,
                      width: 26,
                    ),

                    Text(
                      "Theming",
                      style: textTheme.bodyLarge!.copyWith(
                        color: AppTheme.white,
                      ),
                    ),
                    Switch(
                      value: themingProvider.isDark,
                      activeColor: AppTheme.white,
                      onChanged: (isDark) {
                        themingProvider.changeTheme(
                          isDark ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                    ),
                  ],
                ),

                Divider(color: AppTheme.white),

                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/language.svg',
                      color: AppTheme.white,
                      height: 26,
                      width: 26,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Language",
                      style: textTheme.bodyLarge!.copyWith(
                        color: AppTheme.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
