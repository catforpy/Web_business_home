import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../pages/home/home_page.dart';
import '../pages/about/about_page.dart';
import '../pages/contact/contact_page.dart';
import '../pages/not_found/not_found_page.dart';

/// 应用路由配置
/// 使用 go_router 进行声明式路由管理
class AppRouter {
  // 路由路径常量
  static const String home = '/';
  static const String about = '/about';
  static const String contact = '/contact';

  /// GoRouter 配置
  static final GoRouter router = GoRouter(
    // 初始路由
    initialLocation: home,

    // 路由配置
    routes: [
      // 首页路由
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),

      // 关于页面路由
      GoRoute(
        path: about,
        name: 'about',
        builder: (context, state) => const AboutPage(),
      ),

      // 联系页面路由
      GoRoute(
        path: contact,
        name: 'contact',
        builder: (context, state) => const ContactPage(),
      ),
    ],

    // 404错误页面
    errorBuilder: (context, state) => const NotFoundPage(),
  );

  /// 导航到首页
  static void goToHome(BuildContext context) {
    context.go(home);
  }

  /// 导航到关于页面
  static void goToAbout(BuildContext context) {
    context.go(about);
  }

  /// 导航到联系页面
  static void goToContact(BuildContext context) {
    context.go(contact);
  }

  /// 返回上一页
  static void pop(BuildContext context) {
    context.pop();
  }
}
