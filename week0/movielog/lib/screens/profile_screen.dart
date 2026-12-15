import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../view_models/auth_view_model.dart';
import '../widgets/common_app_bar.dart';
import '../widgets/profile_header.dart';
import '../widgets/stat_item.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    final member = auth.member;

    return Scaffold(
      backgroundColor: AppColors.warmWhite,
      appBar: CommonAppBar(
        title: '내 프로필',
        actions: [
          IconButton(
            tooltip: '앱 정보',
            color: AppColors.violet,
            icon: const Icon(Icons.info_outline),
            onPressed: () => context.push(AboutScreen.routePath),
          ),
          TextButton(
            onPressed: auth.storageCleanupInProgress
                ? null
                : () => context.read<AuthViewModel>().logout(),
            child: const Text('로그아웃'),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProfileHeader(
                member: member,
                status: auth.memberStatus,
                onRetry: () =>
                    context.read<AuthViewModel>().loadMember(force: true),
              ),
              const SizedBox(height: 24),
              Center(
                child: TextButton(
                  onPressed: member == null
                      ? null
                      : () => context.push('/my/profile/edit'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.violet,
                    side: const BorderSide(color: AppColors.violet),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    fixedSize: const Size(127, 42),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  child: const Text('프로필 수정'),
                ),
              ),
              const SizedBox(height: 32),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const Expanded(
                      child: StatItem(label: '본 영화', value: '342'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatItem(
                        label: '평점',
                        value: '4.2',
                        icon: SvgPicture.asset(
                          'assets/icons/star.svg',
                          width: 16,
                          height: 16,
                          semanticsLabel: '평점 별 아이콘',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: StatItem(label: '즐겨찾기', value: '58'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              _MenuRow(
                label: '내가 등록한 평점',
                onTap: () => context.push('/my/ratings'),
              ),
              const SizedBox(height: 12),
              _MenuRow(
                label: '내 즐겨찾기',
                onTap: member == null
                    ? null
                    : () => context.push('/my/favorites'),
              ),
              const SizedBox(height: 26),
              Text(
                '선호하는 장르',
                style: AppTextStyles.titleMedium.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    label: const Text('드라마'),
                    backgroundColor: AppColors.statBorder,
                    side: BorderSide.none,
                    shape: const StadiumBorder(),
                  ),
                  Chip(
                    label: const Text('SF'),
                    backgroundColor: AppColors.statBorder,
                    side: BorderSide.none,
                    shape: const StadiumBorder(),
                  ),
                  Chip(
                    label: const Text('애니메이션'),
                    backgroundColor: AppColors.statBorder,
                    side: BorderSide.none,
                    shape: const StadiumBorder(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.5 : 1,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: AppTextStyles.titleMedium.copyWith(fontSize: 16),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.violet,
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
