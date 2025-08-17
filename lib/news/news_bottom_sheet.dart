import 'package:flutter/material.dart';
import 'package:news/app_them.dart';
import 'package:news/news/news_details_screen.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';

class NewsBottomSheet extends StatelessWidget {
  final String title;
  final String imagePath;
  final int id;

  const NewsBottomSheet({
    super.key,
    required this.title,
    required this.imagePath,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    Size size = MediaQuery.of(context).size;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
        border: Border.all(
          color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                height: size.height * 0.25,
                fit: BoxFit.fill,
                width: double.infinity,
              ),
            ),
            const SizedBox(height: 10),

            Text(
              title,
              style: textTheme.titleMedium!.copyWith(
                color: themingProvider.isDark ? AppTheme.black : AppTheme.white,
              ),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButtonTheme(
                data: ElevatedButtonThemeData(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themingProvider.isDark
                        ? AppTheme.black
                        : AppTheme.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushNamed(NewsDetailsScreen.routeName);
                  },
                  child: Text(
                    "View Full Article",
                    style: textTheme.titleMedium!.copyWith(
                      color: themingProvider.isDark
                          ? AppTheme.white
                          : AppTheme.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
