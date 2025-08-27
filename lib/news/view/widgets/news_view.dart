import 'package:flutter/material.dart';

import 'package:news/shared/app_them.dart';
import 'package:news/news/data/models/news.dart';

import 'package:news/news/view_model/news_view_model.dart';
import 'package:news/sources/data/models/source.dart';

import 'package:news/news/view/widgets/news_item.dart';
import 'package:news/sources/view/widgets/tab_item.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:news/sources/view_model/sources_view_model.dart';
import 'package:news/shared/wigets/error_indicator.dart';
import 'package:news/shared/wigets/loading_indicator.dart';
import 'package:provider/provider.dart';

class NewsView extends StatefulWidget {
  String categoryId;

  NewsView({required this.categoryId});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int currentIndex = 0;
  SourcesViewModel sourcesViewModel = SourcesViewModel();
  NewsViewModel newsViewModel = NewsViewModel();

  @override
  void initState() {
    sourcesViewModel.getSources(widget.categoryId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    return ChangeNotifierProvider(
      create: (_) => sourcesViewModel,
      child: Consumer<SourcesViewModel>(
        builder: (_, viewModel, _) {
          if (viewModel.isLoading) {
            return LoadingIndicator();
          } else if (viewModel.errorMassage != null) {
            return ErrorIndicator(viewModel.errorMassage!);
          }
          List<Source> sources = viewModel.sources;
          newsViewModel.getNews(viewModel.sources[currentIndex].id!);
          return Column(
            children: [
              DefaultTabController(
                length: sources.length,

                child: TabBar(
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  indicatorColor: themingProvider.isDark
                      ? AppTheme.white
                      : AppTheme.black,
                  tabAlignment: TabAlignment.start,
                  labelPadding: EdgeInsetsDirectional.only(start: 16),
                  tabs: sources
                      .map(
                        (source) => TabItem(
                          source: source,
                          isSelected: currentIndex == sources.indexOf(source),
                        ),
                      )
                      .toList(),
                  onTap: (index) {
                    if (index == currentIndex) return;
                    setState(() {
                      currentIndex = index;
                    });
                  },
                ),
              ),

              SizedBox(height: 16),
              Expanded(
                child: ChangeNotifierProvider(
                  create: (_) => newsViewModel,
                  child: Consumer<NewsViewModel>(
                    builder: (_, viewModel, _) {
                      if (viewModel.isLoading) {
                        return LoadingIndicator();
                      } else if (viewModel.errorMassage != null) {
                        return ErrorIndicator(viewModel.errorMassage!);
                      } else {
                        List<News> newsList = viewModel.newsList;
                        if (newsList.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 48,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "no news found",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        }

                        return ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          itemBuilder: (context, index) =>
                              NewsItem(newsList[index]),
                          separatorBuilder: (_, __) => SizedBox(height: 16),
                          itemCount: newsList.length,
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
