import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:codebase_app/blocs/folk_medicine/folk_medicine.dart';
import 'package:codebase_app/gen/i18n/generated_locales/l10n.dart';
import 'package:codebase_app/res/colors.dart';
import 'package:codebase_app/ui/screen/screen.dart';
import 'package:codebase_app/ui/widget/base_appbar.dart';
import 'package:codebase_app/ui/widget/widget.dart';

class FolkMedicineListScreen extends StatelessWidget {
  final String categoryId;
  const FolkMedicineListScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  Widget _buildBody(BuildContext context) {
    return BaseScreen(
      stateWidget: CustomBlocResult<FolkMedicineBloc, FolkMedicineState>(
        loadingState: (state) => state is FolkMedicineLoading,
        errorState: (state) => state is FolkMedicineError,
        emptyState: (state) => state is FolkMedicineEmpty,
        onRefresh: () => context.read<FolkMedicineBloc>().add(
          RefreshFolkMedicine(categoryId: categoryId),
        ),
      ),
      onBackPress: () => Navigator.pop(context),
      customAppBar: BaseAppBar(
        title: AppLocalizations.current.featuredMedicine.toUpperCase(),
        showBackButton: true,
        backgroundColor: AppColors.secondaryBrand,
      ),
      body: FolkMedicineListBodyScreen(categoryId: categoryId),
    );
  }
}
