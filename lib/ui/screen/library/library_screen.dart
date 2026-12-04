import 'package:flutter/material.dart';
import 'package:codebase_app/gen/i18n/generated_locales/l10n.dart';
import 'package:codebase_app/res/colors.dart';
import 'package:codebase_app/ui/screen/library/library_body_screen.dart';
import 'package:codebase_app/ui/widget/base_appbar.dart';
import 'package:codebase_app/ui/widget/base_screen.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      colorBg: AppColors.white,
      customAppBar: BaseAppBar(
        centerTitle: true,
        title: AppLocalizations.current.library,
        showBackButton: false,
        backgroundColor: AppColors.secondaryBrand,
      ),
      body: LibraryBodyScreen(),
    );
  }
}
