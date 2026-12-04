import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:codebase_app/blocs/cubit.dart';
import 'package:codebase_app/ui/widget/base_appbar.dart';
import 'package:codebase_app/ui/widget/base_screen.dart';
import 'package:codebase_app/ui/widget/base_loading.dart';
import 'package:codebase_app/blocs/base_bloc/base.dart';
import 'package:codebase_app/gen/i18n/generated_locales/l10n.dart';
import 'package:codebase_app/res/dimens.dart';
import 'package:codebase_app/blocs/page_cubit.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:codebase_app/utils/html_style_helper.dart';
import 'package:codebase_app/utils/html_content_processor.dart';
import 'package:codebase_app/ui/widget/loading_template.dart';
import 'package:codebase_app/res/colors.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<PageCubit>().getPageBySlug('securityandpravicy');
    return BaseScreen(
      customAppBar: _buildAppBar(context),
      colorTitle: AppColors.white,
      stateWidget: CustomLoading<PageCubit>(
        message: AppLocalizations.current.loading,
        size: AppDimens.SIZE_32,
        loadingType: LoadingType.threeArchedCircle,
      ),
      body: _buildBody(context),
    );
  }

  BaseAppBar _buildAppBar(BuildContext context) {
    return BaseAppBar(
      title: AppLocalizations.current.privacyAndSecurity,
      showBackButton: true,
      onBackTap: () => Navigator.pop(context),
      backgroundColor: AppColors.secondaryBrand,
    );
  }

  Widget _buildBody(BuildContext context) {
    return BlocBuilder<PageCubit, BaseState>(
      bloc: context.read<PageCubit>(),
      builder: (context, state) {
        if (state is LoadedState) {
          final rawContent = state.data.content ?? '';

          // Process HTML content to handle encoded entities and code blocks
          final processedContent = HtmlContentProcessor.processHtmlContent(
            rawContent,
          );

          if (processedContent.isEmpty) {
            return const Center(
              child: Text(
                'Không có nội dung để hiển thị',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          return SingleChildScrollView(
            physics: const ScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Html(
              data: processedContent,
              style: HtmlStyleHelper.getNewsContentStyle(),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
