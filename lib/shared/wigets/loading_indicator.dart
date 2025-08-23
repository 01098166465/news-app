import 'package:flutter/material.dart';
import 'package:news/shared/app_them.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';

class LoadingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);
    return Center(
      child: CircularProgressIndicator(
        color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
      ),
    );
  }
}
