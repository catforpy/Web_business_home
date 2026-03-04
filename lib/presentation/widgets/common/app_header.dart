import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../routes/app_router.dart';

/// 应用顶部导航栏
class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Row(
            children: [
              // Logo
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => AppRouter.goToHome(context),
                  child: Text(
                    'Flutter官网',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // 导航菜单
              _NavLink(
                label: '首页',
                path: '/',
                onTap: () => AppRouter.goToHome(context),
              ),
              const SizedBox(width: 24),
              _NavLink(
                label: '关于',
                path: AppRouter.about,
                onTap: () => AppRouter.goToAbout(context),
              ),
              const SizedBox(width: 24),
              _NavLink(
                label: '联系',
                path: AppRouter.contact,
                onTap: () => AppRouter.goToContact(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 导航链接组件
class _NavLink extends StatelessWidget {
  final String label;
  final String path;
  final VoidCallback onTap;

  const _NavLink({
    required this.label,
    required this.path,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // 检查当前路由是否匹配
    final isActive = _isCurrentRoute(context, path);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isActive
                ? theme.colorScheme.primary.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: theme.textTheme.titleMedium?.copyWith(
              color: isActive ? theme.colorScheme.primary : null,
              fontWeight: isActive ? FontWeight.bold : null,
            ),
          ),
        ),
      ),
    );
  }

  // 检查当前路由
  bool _isCurrentRoute(BuildContext context, String path) {
    try {
      final state = GoRouterState.of(context);
      return state.uri.path == path;
    } catch (e) {
      return false;
    }
  }
}
