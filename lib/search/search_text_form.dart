import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news/app_them.dart';

class SearchTextForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return TextFormField(
      style: textTheme.bodyLarge,

      decoration: InputDecoration(
        suffixIcon: IconButton(
          icon: Icon(Icons.clear, color: AppTheme.black),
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
          color: AppTheme.black,
        ),
        hintText: 'Search',
        hintStyle: textTheme.bodyLarge,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppTheme.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppTheme.black),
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
