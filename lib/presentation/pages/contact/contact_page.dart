import 'package:flutter/material.dart';
import '../../widgets/common/app_header.dart';
import '../../widgets/common/app_footer.dart';
import '../../routes/app_router.dart';

/// 联系页面
class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true;
      });

      // 模拟提交
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });

        // 显示成功提示
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('消息已发送！我们会尽快联系您。'),
            backgroundColor: Colors.green,
          ),
        );

        // 清空表单
        _nameController.clear();
        _emailController.clear();
        _messageController.clear();
      }
    }
  }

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
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 标题
                            Text(
                              '联系我们',
                              style: theme.textTheme.displayMedium,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '有任何问题或建议？请随时与我们联系。',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: theme.colorScheme.onSurface
                                    .withOpacity(0.7),
                              ),
                            ),
                            const SizedBox(height: 32),

                            // 姓名
                            TextFormField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: '姓名',
                                hintText: '请输入您的姓名',
                                prefixIcon: Icon(Icons.person),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return '请输入姓名';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // 邮箱
                            TextFormField(
                              controller: _emailController,
                              decoration: const InputDecoration(
                                labelText: '邮箱',
                                hintText: '请输入您的邮箱',
                                prefixIcon: Icon(Icons.email),
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return '请输入邮箱';
                                }
                                if (!value.contains('@')) {
                                  return '请输入有效的邮箱地址';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // 消息
                            TextFormField(
                              controller: _messageController,
                              decoration: const InputDecoration(
                                labelText: '消息',
                                hintText: '请输入您想说的话',
                                prefixIcon: Icon(Icons.message),
                                border: OutlineInputBorder(),
                              ),
                              maxLines: 5,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return '请输入消息内容';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 24),

                            // 提交按钮
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                onPressed: _isSubmitting ? null : _submitForm,
                                child: _isSubmitting
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text('发送消息'),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // 返回按钮
                            Center(
                              child: TextButton(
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
              ),
            ),
          ),
          const AppFooter(),
        ],
      ),
    );
  }
}
