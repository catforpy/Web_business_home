import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../application/blocs/theme/theme_bloc.dart';
import '../../../application/blocs/counter/counter_bloc.dart';
import '../../widgets/common/app_header.dart';
import '../../widgets/common/app_footer.dart';
import '../../routes/app_router.dart';

/// 首页
///
/// 展示网站的主要内容区域
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // 顶部导航栏
          const AppHeader(),

          // 主内容区域
          Expanded(
            child: ListView(
              children: const [
                _HeroSection(),
                _FeaturesSection(),
                _DemoSection(),
                _CTASection(),
              ],
            ),
          ),

          // 底部
          const AppFooter(),
        ],
      ),
    );
  }
}

/// Hero区域 - 主要展示区
class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Container(
      height: size.height * 0.8,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary.withOpacity(0.1),
            theme.colorScheme.secondary.withOpacity(0.1),
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Flutter Web 官网',
                style: theme.textTheme.displayLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Text(
                '现代化、模块化、高性能的官方网站解决方案',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.8),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => AppRouter.goToAbout(context),
                    child: const Text('了解更多'),
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton(
                    onPressed: () => AppRouter.goToContact(context),
                    child: const Text('联系我们'),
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

/// 特性展示区域
class _FeaturesSection extends StatelessWidget {
  const _FeaturesSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(64),
      child: Column(
        children: [
          Text(
            '核心特性',
            style: theme.textTheme.displaySmall,
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 32,
            runSpacing: 32,
            alignment: WrapAlignment.center,
            children: [
              _FeatureCard(
                icon: Icons.speed,
                title: '高性能',
                description: '代码分割、懒加载、图片优化',
              ),
              _FeatureCard(
                icon: Icons.widgets,
                title: '模块化',
                description: '可动态配置的内容模块系统',
              ),
              _FeatureCard(
                icon: Icons.animation,
                title: '丰富动画',
                description: 'Lottie动画和自定义动画效果',
              ),
              _FeatureCard(
                icon: Icons.phone_android,
                title: '响应式',
                description: '完美适配各种屏幕尺寸',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 特性卡片
class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// 演示区域 - 展示状态管理
class _DemoSection extends StatelessWidget {
  const _DemoSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(64),
      color: theme.colorScheme.surface,
      child: Column(
        children: [
          Text(
            '状态管理演示',
            style: theme.textTheme.displaySmall,
          ),
          const SizedBox(height: 48),

          // 计数器示例 - 使用Bloc状态管理
          BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) {
              return Card(
                child: Container(
                  width: 400,
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      Text(
                        '计数器示例',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        '${state.count}',
                        style: theme.textTheme.displayLarge?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<CounterBloc>().add(DecrementEvent());
                            },
                            icon: const Icon(Icons.remove),
                            label: const Text('减少'),
                          ),
                          const SizedBox(width: 16),
                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<CounterBloc>().add(IncrementEvent());
                            },
                            icon: const Icon(Icons.add),
                            label: const Text('增加'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 32),

          // 主题切换示例
          BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              return Card(
                child: Container(
                  width: 400,
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      Text(
                        '主题切换',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 24),
                      SwitchListTile(
                        title: const Text('深色模式'),
                        subtitle: const Text('点击切换主题'),
                        value: state.isDarkMode,
                        onChanged: (value) {
                          context.read<ThemeBloc>().add(ToggleThemeEvent());
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// CTA区域 - 行动号召
class _CTASection extends StatelessWidget {
  const _CTASection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(64),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.secondary,
          ],
        ),
      ),
      child: Column(
        children: [
          Text(
            '准备好开始了吗？',
            style: theme.textTheme.displayMedium?.copyWith(
              color: theme.colorScheme.onPrimary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            '立即使用Flutter构建您的官方网站',
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.onPrimary.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => AppRouter.goToContact(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.onPrimary,
              foregroundColor: theme.colorScheme.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: 48,
                vertical: 16,
              ),
            ),
            child: const Text('开始使用', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}
