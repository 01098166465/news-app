import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/shared/app_them.dart';
import 'package:news/providers/theming_provider.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  VoidCallback onGoToHomeClicked;

  HomeDrawer({required this.onGoToHomeClicked});
  List<Language> language = [
    Language(code: "en", name: "English"),
    Language(code: "ar", name: "العربية"),
  ];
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
            child: Text(
              AppLocalizations.of(context)!.newsapp,
              style: textTheme.titleLarge!.copyWith(
                color: AppTheme.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () {
                onGoToHomeClicked();
                Navigator.pop(context);
              },
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/Home.svg',
                      color: AppTheme.white,
                    ),
                    SizedBox(width: 8),
                    Text(
                      AppLocalizations.of(context)!.gotohome,
                      style: textTheme.bodyLarge!.copyWith(
                        color: AppTheme.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              spacing: 10,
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
                      AppLocalizations.of(context)!.theming,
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
                        if (isDark) {
                          Navigator.pop(context);
                        } else {
                          Navigator.pop(context);
                        }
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
                      AppLocalizations.of(context)!.language,
                      style: textTheme.bodyLarge!.copyWith(
                        color: AppTheme.white,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,

                  padding: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppTheme.white,
                    border: Border.all(color: AppTheme.white),
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: DropdownButton(
                    borderRadius: BorderRadius.circular(16),
                    underline: SizedBox(),
                    isExpanded: true,
                    iconEnabledColor: AppTheme.black,

                    value: themingProvider.languageCode,
                    style: textTheme.titleLarge!.copyWith(
                      color: AppTheme.black,
                      fontWeight: FontWeight.bold,
                    ),
                    items: language
                        .map(
                          (language) => DropdownMenuItem(
                            value: language.code,
                            child: Text(language.name),
                          ),
                        )
                        .toList(),
                    onChanged: (languageCode) {
                      if (languageCode == null) return;
                      {
                        Navigator.pop(context);
                      }
                      themingProvider.changeLanguage(languageCode);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Language {
  String code;
  String name;
  Language({required this.code, required this.name});
}
