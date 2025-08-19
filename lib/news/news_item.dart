import 'package:flutter/material.dart';
import 'package:news/app_them.dart';
import 'package:news/models/news_response/news.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'news_bottom_sheet.dart';

class NewsItem extends StatelessWidget {
  News news;

  NewsItem(this.news);

  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    // DateTime dateTime = DateTime.now().subtract(Duration(minutes: 120));
    Size size = MediaQuery.of(context).size;
    TextTheme textTheme = Theme.of(context).textTheme;
    //  const title =
    //  "40-year-old man falls 200 feet to his death while canyoneering at national park.40-year-old man falls 200 feet to his death while canyoneering at national park";

    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          isScrollControlled: true,
          builder: (context) {
            return NewsBottomSheet(
              title: news.title!,
              imagePath: "assets/images/news.png",
            );
          },
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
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
              news.title!,
              style: textTheme.titleMedium!.copyWith(
                color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("By : ${news.source!.name}", style: textTheme.labelSmall),
                Text(
                  timeago.format(DateTime.parse(news.publishedAt!)),
                  style: textTheme.labelSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
