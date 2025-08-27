import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/api/api_service.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/shared/app_them.dart';
import 'package:news/news/data/models/news_response.dart';
import 'package:news/news/data/models/news.dart';
import 'package:news/news/view/widgets/news_bottom_sheet.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;

class SearchScreen extends StatefulWidget {
  static const routeName = "/search";
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();
  List<News> newsList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    _searchNews("bitcoin");
  }

  Future<void> _searchNews(String query) async {
    if (query.isEmpty) return;
    setState(() {
      isLoading = true;
    });
    try {
      NewsResponse response = await APIService.getEveryThingArticles(query);
      setState(() {
        newsList = response.newsList ?? [];
      });
    } catch (e) {
      print("Error: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size size = MediaQuery.of(context).size;
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    return Scaffold(
      backgroundColor: themingProvider.isDark ? AppTheme.black : AppTheme.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back,
            color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
          ),
        ),
        title: Text(
          AppLocalizations.of(context)!.searchnews,
          style: textTheme.titleLarge!.copyWith(
            color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
          ),
        ),
        backgroundColor: themingProvider.isDark
            ? AppTheme.black
            : AppTheme.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          spacing: 16,
          children: [
            TextField(
              style: textTheme.titleMedium!.copyWith(
                color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
              ),
              controller: searchController,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.searchfornews,
                hintStyle: textTheme.bodyLarge!.copyWith(
                  color: themingProvider.isDark
                      ? AppTheme.white
                      : AppTheme.black,
                ),
                border: OutlineInputBorder(
                  borderSide: themingProvider.isDark
                      ? BorderSide(color: AppTheme.white)
                      : BorderSide(color: AppTheme.black),
                  borderRadius: BorderRadius.circular(16),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: themingProvider.isDark
                      ? BorderSide(color: AppTheme.white)
                      : BorderSide(color: AppTheme.black),
                  borderRadius: BorderRadius.circular(16),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: themingProvider.isDark
                      ? BorderSide(color: AppTheme.white)
                      : BorderSide(color: AppTheme.black),
                  borderRadius: BorderRadius.circular(16),
                ),

                prefixIcon: SvgPicture.asset(
                  "assets/icons/Search.svg",
                  color: themingProvider.isDark ? AppTheme.white : Colors.black,
                  height: 20,
                  width: 20,
                  fit: BoxFit.scaleDown,
                ),
              ),
              onChanged: (value) {
                _searchNews(value);
              },
            ),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.separated(
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemCount: newsList.length,
                      itemBuilder: (context, index) {
                        final news = newsList[index];
                        return InkWell(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(20),
                                ),
                              ),
                              isScrollControlled: true,
                              builder: (context) {
                                return NewsBottomSheet(news);
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: themingProvider.isDark
                                    ? AppTheme.white
                                    : AppTheme.black,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        news.urlToImage ??
                                        "https://as1.ftcdn.net/v2/jpg/05/03/24/40/1000_F_503244059_fRjgerSXBfOYZqTpei4oqyEpQrhbpOML.jpg",

                                    placeholder: (context, url) =>
                                        CircularProgressIndicator(),
                                    errorWidget: (context, url, error) =>
                                        Icon(Icons.error),
                                    height: size.height * 0.25,
                                    fit: BoxFit.fill,
                                    width: double.infinity,
                                  ),
                                ),

                                const SizedBox(height: 10),
                                Text(
                                  news.title!,
                                  style: textTheme.titleMedium!.copyWith(
                                    color: themingProvider.isDark
                                        ? AppTheme.white
                                        : AppTheme.black,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 10),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "By : ${news.source!.name}",
                                      style: textTheme.labelSmall,
                                    ),
                                    Text(
                                      timeago.format(
                                        DateTime.parse(news.publishedAt!),
                                      ),
                                      style: textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
