import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'localization_service.dart';
import '../constants/app_constants.dart';

class LanguageSwitcher extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<LocalizationService>(
      builder: (context, localizationService, child) {
        return PopupMenuButton<String>(
          icon: Icon(Icons.language),
          onSelected: (String languageCode) {
            localizationService.changeLanguage(languageCode);
          },
          itemBuilder: (context) {
            return [
              PopupMenuItem(
                value: LanguageCodes.english,
                child: Row(
                  children: [
                    Icon(
                      localizationService.languageCode == LanguageCodes.english
                          ? Icons.check
                          : Icons.circle_outlined,
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Text('English'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: LanguageCodes.hindi,
                child: Row(
                  children: [
                    Icon(
                      localizationService.languageCode == LanguageCodes.hindi
                          ? Icons.check
                          : Icons.circle_outlined,
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Text('हिंदी'),
                  ],
                ),
              ),
            ];
          },
        );
      },
    );
  }
}