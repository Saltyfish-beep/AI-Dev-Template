import 'package:flutter/material.dart';

import 'package:flutter_template/src/app/router/app_router.dart';
import 'package:flutter_template/src/features/profile/presentation/widgets/profile_summary_card.dart';
import 'package:flutter_template/src/shared/widgets/app_page_scaffold.dart';
import 'package:flutter_template/src/shared/widgets/app_section_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppPageScaffold(
      title: '个人中心',
      child: _ProfilePageBody(),
    );
  }
}

class _ProfilePageBody extends StatelessWidget {
  const _ProfilePageBody();

  void _goHome(BuildContext context) {
    final NavigatorState navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }

    navigator.pushReplacementNamed(AppRouter.home);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '这是模板自带的个人中心演示页面，可作为新增功能模块时的参考。',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          const AppSectionCard(
            title: '模拟个人资料',
            child: ProfileSummaryCard(),
          ),
          const SizedBox(height: 16),
          const AppSectionCard(
            title: '本页演示点',
            child: _ProfileHighlights(),
          ),
          const SizedBox(height: 16),
          AppSectionCard(
            title: '页面操作',
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: <Widget>[
                FilledButton.icon(
                  onPressed: () => _goHome(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('返回首页'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('这里可以继续扩展编辑资料、设置、订单等真实业务。'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.tips_and_updates_outlined),
                  label: const Text('查看扩展提示'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHighlights extends StatelessWidget {
  const _ProfileHighlights();

  static const List<String> _items = <String>[
    '功能模块独立目录划分',
    '通过 app/router 注册页面入口',
    '从首页 demo 列表进入目标模块',
    '通过模块内 README 约束后续扩展方式',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _items
          .map(
            (String item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Icon(
                      Icons.check_circle_outline,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(item),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
