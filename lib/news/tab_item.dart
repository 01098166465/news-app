import 'package:flutter/material.dart';

import 'package:news/models/sources_response/source.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';

class TabItem extends StatelessWidget {
  Source source;
  bool isSelected;

  TabItem({super.key, required this.source, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    return Text(
      source.name!,
      style: themingProvider.isDark
          ? isSelected
                ? textTheme.titleMedium!.copyWith(color: Colors.white)
                : textTheme.titleSmall!.copyWith(color: Colors.white)
          : isSelected
          ? textTheme.titleMedium!.copyWith(color: Colors.black)
          : textTheme.bodySmall!.copyWith(color: Colors.black),
    );
  }
}
