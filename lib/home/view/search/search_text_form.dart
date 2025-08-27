import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news/shared/app_them.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';

class SearchTextForm extends StatelessWidget {
  final Function(String) onSubmit;

  const SearchTextForm({Key? key, required this.onSubmit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ThemingProvider themingProvider = Provider.of<ThemingProvider>(context);

    return TextFormField(
      style: textTheme.bodyLarge!.copyWith(
        color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
      ),

      onFieldSubmitted: onSubmit,
      decoration: InputDecoration(
        suffixIcon: IconButton(
          icon: Icon(
            Icons.clear,
            color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
          ),
          onPressed: () {
            FocusScope.of(context).unfocus();
            SystemChannels.textInput.invokeMethod('TextInput.hide');
          },
        ),
        prefixIcon: SvgPicture.asset(
          'assets/icons/Search.svg',
          height: 24,
          width: 24,
          fit: BoxFit.scaleDown,
          color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
        ),
        hintText: 'Search',
        hintStyle: textTheme.bodyLarge!.copyWith(
          color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: themingProvider.isDark ? AppTheme.white : AppTheme.black,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
