import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scale_size/scale_size.dart';
import 'package:codebase_app/blocs/base_bloc/base.dart';
import 'package:codebase_app/blocs/cubit.dart';
import 'package:codebase_app/domain/data/enums/enums.dart';
import 'package:codebase_app/domain/data/models/models.dart';
import 'package:codebase_app/domain/network/api_constant.dart';
import 'package:codebase_app/gen/i18n/generated_locales/l10n.dart';
import 'package:codebase_app/res/colors.dart';
import 'package:codebase_app/res/dimens.dart';
import 'package:codebase_app/ui/widget/base_appbar.dart';
import 'package:codebase_app/ui/widget/widget.dart';

class AuthorDetailScreen extends StatelessWidget {
  final AuthorModel author;

  const AuthorDetailScreen({super.key, required this.author});

  @override
  Widget build(BuildContext context) {
    context.read<UserInteractionCubit>().resetState();
    return BaseScreen(
      interactionTarget: InteractionTarget.author,
      interactionId: author.id,
      customAppBar: _buildCustomAppBar(context),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimens.SIZE_16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildBasicInfo(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildBiography(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildCareer(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildAchievements(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildContributions(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildWorks(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildPhilosophy(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildLegacy(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildQuotes(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildAnecdotes(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildHonors(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildMemorials(),
          const SizedBox(height: AppDimens.SIZE_24),
          _buildReferences(),
        ],
      ),
    );
  }

  Widget _buildCustomAppBar(BuildContext context) {
    return BaseAppBar(
      title: author.name ?? AppLocalizations.current.noName,
      showBackButton: true,
      onBackTap: () {
        Navigator.pop(context);
      },
      actions: [
        IconButton(
          icon: BlocBuilder<UserInteractionCubit, BaseState>(
            buildWhen: (prev, curr) => curr is LoadedUserInteractionState,
            builder: (context, state) {
              if (state is LoadedUserInteractionState) {
                final isLiked = context.read<UserInteractionCubit>().isLiked;
                return Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: AppColors.white,
                );
              }
              return Icon(Icons.favorite_border, color: AppColors.white);
            },
          ),
          onPressed: () {
            final id = author.id ?? '';
            if (id.isEmpty) return;

            // Get current state to determine if liked

            final isLiked = context.read<UserInteractionCubit>().isLiked;

            if (!isLiked) {
              context.read<UserInteractionCubit>().like(
                targetType: InteractionTarget.author.value,
                targetId: id,
              );
            } else {
              context.read<UserInteractionCubit>().unlike(
                targetType: InteractionTarget.author.value,
                targetId: id,
              );
            }
          },
        ),
        IconButton(
          icon: Icon(Icons.share, color: AppColors.white),
          onPressed: () {
            final id = author.id ?? '';
            if (id.isEmpty) return;
            context.read<UserInteractionCubit>().share(
              targetType: InteractionTarget.author.value,
              targetId: id,
            );
          },
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 120.sw,
          height: 80.sh,
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(
              color: AppColors.textHintGrey.withValues(alpha: 0.2),
            ),
          ),
          child: author.avatar != null || author.portrait != null
              ? BaseNetworkImage(
                  width: 120.sw,
                  height: 90.sh,
                  url:
                      ApiConstant.apiHost + (author.avatar ?? author.portrait!),
                  fit: BoxFit.cover,
                )
              : Icon(Icons.person, size: 60, color: AppColors.textMediumGrey),
        ),
        const SizedBox(width: AppDimens.SIZE_16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextLabel(
                author.name ?? AppLocalizations.current.noName,
                fontSize: AppDimens.SIZE_18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
              if (author.alias != null && author.alias!.isNotEmpty) ...[
                CustomTextLabel(
                  '${AppLocalizations.current.alias}: ${author.alias}',
                  fontSize: AppDimens.SIZE_14,
                  color: AppColors.textMediumGrey,
                ),
              ],
              const SizedBox(height: AppDimens.SIZE_8),
              BlocBuilder<UserInteractionCubit, BaseState>(
                buildWhen: (prev, curr) =>
                    curr is LoadedInteractionStatsState<InteractionStatsModel>,
                builder: (context, state) {
                  if (state
                      is LoadedInteractionStatsState<InteractionStatsModel>) {
                    final viewCount = state.data.viewCount ?? 0;
                    final likeCount = state.data.likeCount ?? 0;
                    return Row(
                      children: [
                        if (viewCount > 0) ...[
                          Icon(
                            Icons.visibility,
                            size: AppDimens.SIZE_16,
                            color: AppColors.textMediumGrey,
                          ),
                          const SizedBox(width: AppDimens.SIZE_4),
                          CustomTextLabel(
                            '$viewCount',
                            fontSize: AppDimens.SIZE_14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textMediumGrey,
                          ),
                          const SizedBox(width: AppDimens.SIZE_16),
                        ],
                        if (likeCount > 0) ...[
                          Icon(
                            Icons.favorite,
                            size: AppDimens.SIZE_16,
                            color: AppColors.textMediumGrey,
                          ),
                          const SizedBox(width: AppDimens.SIZE_4),
                          CustomTextLabel(
                            '$likeCount',
                            fontSize: AppDimens.SIZE_14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textMediumGrey,
                          ),
                        ],
                      ],
                    );
                  }
                  return SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBasicInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextLabel(
          AppLocalizations.current.basicInfo,
          fontSize: AppDimens.SIZE_20,
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
        ),
        const SizedBox(height: AppDimens.SIZE_16),
        _buildInfoRow(AppLocalizations.current.birthPlace, author.birthPlace),
        _buildInfoRow(AppLocalizations.current.deathPlace, author.deathPlace),
        _buildInfoRow(AppLocalizations.current.era, author.era),
        _buildInfoRow(AppLocalizations.current.dynasty, author.dynasty),
        _buildInfoRow(AppLocalizations.current.specialty, author.specialty),
        _buildInfoRow(AppLocalizations.current.teacher, author.teacher),
        _buildInfoRow(AppLocalizations.current.students, author.students),
      ],
    );
  }

  Widget _buildInfoRow(String label, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.SIZE_8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: CustomTextLabel(
              '$label:',
              fontSize: AppDimens.SIZE_14,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          Expanded(
            child: CustomTextLabel(
              value,
              fontSize: AppDimens.SIZE_14,
              color: AppColors.textMediumGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBiography() {
    if (author.biography == null || author.biography!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(AppLocalizations.current.biography, author.biography!);
  }

  Widget _buildCareer() {
    if (author.career == null || author.career!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(AppLocalizations.current.career, author.career!);
  }

  Widget _buildAchievements() {
    if (author.achievements == null || author.achievements!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(
      AppLocalizations.current.achievements,
      author.achievements!,
    );
  }

  Widget _buildContributions() {
    if (author.contributions == null || author.contributions!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(
      AppLocalizations.current.contributions,
      author.contributions!,
    );
  }

  Widget _buildWorks() {
    if (author.works == null || author.works!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(AppLocalizations.current.works, author.works!);
  }

  Widget _buildPhilosophy() {
    if (author.philosophy == null || author.philosophy!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(
      AppLocalizations.current.philosophy,
      author.philosophy!,
    );
  }

  Widget _buildLegacy() {
    if (author.legacy == null || author.legacy!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(AppLocalizations.current.legacy, author.legacy!);
  }

  Widget _buildQuotes() {
    if (author.quotes == null || author.quotes!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(AppLocalizations.current.quotes, author.quotes!);
  }

  Widget _buildAnecdotes() {
    if (author.anecdotes == null || author.anecdotes!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(AppLocalizations.current.anecdotes, author.anecdotes!);
  }

  Widget _buildHonors() {
    if (author.honors == null || author.honors!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(AppLocalizations.current.honors, author.honors!);
  }

  Widget _buildMemorials() {
    if (author.memorials == null || author.memorials!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(AppLocalizations.current.memorials, author.memorials!);
  }

  Widget _buildReferences() {
    if (author.references == null || author.references!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSection(
      AppLocalizations.current.references,
      author.references!,
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextLabel(
          title,
          fontSize: AppDimens.SIZE_18,
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
        ),
        const SizedBox(height: AppDimens.SIZE_12),
        CustomTextLabel(
          content,
          fontSize: AppDimens.SIZE_14,
          color: AppColors.textMediumGrey,
        ),
      ],
    );
  }
}
