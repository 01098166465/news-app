import 'package:flutter/material.dart';
import 'package:news/shared/app_them.dart';
import 'package:news/news/data/models/news.dart';

import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsBottomSheet extends StatelessWidget {
  News news;

  NewsBottomSheet(this.news);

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
              child: Image.network(
                news.urlToImage ??
                    "https://as1.ftcdn.net/v2/jpg/05/03/24/40/1000_F_503244059_fRjgerSXBfOYZqTpei4oqyEpQrhbpOML.jpg",
                height: size.height * 0.25,
                fit: BoxFit.fill,
                width: double.infinity,
              ),
            ),
            const SizedBox(height: 10),

            Text(
              news.content ?? "",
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
                  onPressed: () async {
                    final Uri url = Uri.parse(news.url ?? "");
                    if (await canLaunchUrl(url)) {
                      await launchUrl(
                        url,
                        mode: LaunchMode.externalApplication,
                      );
                    }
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
