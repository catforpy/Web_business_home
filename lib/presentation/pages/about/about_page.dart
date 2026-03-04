import 'package:flutter/material.dart';
import '../../widgets/common/app_header.dart';
import '../../widgets/common/app_footer.dart';
import '../../routes/app_router.dart';

/// 关于页面
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        children: [
          const AppHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(64),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 页面标题
                      Text(
                        '关于我们',
                        style: theme.textTheme.displayLarge,
                      ),
                      const SizedBox(height: 32),

                      // 内容
                      _Section(
                        title: '项目简介',
                        content:
                            '这是一个基于Flutter Web技术栈构建的现代化、模块化、高性能的官方网站项目。'
                            '采用Clean Architecture架构模式，实现了完整的内容管理系统。',
                      ),
                      const SizedBox(height: 32),

                      _Section(
                        title: '技术架构',
                        content:
                            '项目采用分层架构设计，包括表现层、应用层、领域层和数据层。'
                            '使用BLoC模式进行状态管理，go_router进行路由管理。',
                      ),
                      const SizedBox(height: 32),

                      _Section(
                        title: '核心特性',
                        content:
                            '• 模块化设计：内容模块可动态配置\n'
                            '• 响应式布局：完美适配各种设备\n'
                            '• 丰富动画：流畅的用户体验\n'
                            '• 高性能：代码分割和懒加载',
                      ),
                      const SizedBox(height: 48),

                      // 返回按钮
                      Center(
                        child: ElevatedButton(
                          onPressed: () => AppRouter.goToHome(context),
                          child: const Text('返回首页'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const AppFooter(),
        ],
      ),
    );
  }
}

/// 内容区块
class _Section extends StatelessWidget {
  final String title;
  final String content;

  const _Section({
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Text(
              content,
              style: theme.textTheme.bodyLarge?.copyWith(
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
