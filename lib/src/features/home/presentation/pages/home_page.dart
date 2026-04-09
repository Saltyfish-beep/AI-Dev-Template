import 'package:flutter/material.dart';

import 'package:flutter_template/src/core/constants/app_constants.dart';
import 'package:flutter_template/src/features/home/presentation/widgets/home_demo_list.dart';
import 'package:flutter_template/src/features/home/presentation/widgets/home_rule_list.dart';
import 'package:flutter_template/src/shared/widgets/app_page_scaffold.dart';
import 'package:flutter_template/src/shared/widgets/app_section_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppPageScaffold(
      title: AppConstants.appName,
      child: _HomePageBody(),
    );
  }
}

class _HomePageBody extends StatelessWidget {
  const _HomePageBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            AppConstants.versionLabel,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '一套面向团队协作与 AI 辅助开发的 Flutter 通用空壳模板。',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          const AppSectionCard(
            title: '模板目标',
            child: Text(
              '从干净脚手架开始，在早期就把边界和分层固定下来，让每个业务模块都能在自己的目录中独立演进。',
            ),
          ),
          const SizedBox(height: 16),
          const AppSectionCard(
            title: '内置演示功能',
            child: HomeDemoList(),
          ),
          const SizedBox(height: 16),
          const AppSectionCard(
            title: '开发约束',
            child: HomeRuleList(),
          ),
          const SizedBox(height: 16),
          const AppSectionCard(
            title: '下一步建议',
            child: Text(
              '复制 home 模块结构创建新的业务模块，并在补充具体逻辑前先更新该模块的 README 说明。',
            ),
          ),
        ],
      ),
    );
  }
}
