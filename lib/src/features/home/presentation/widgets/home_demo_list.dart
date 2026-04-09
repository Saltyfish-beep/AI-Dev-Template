import 'package:flutter/material.dart';

import 'package:flutter_template/src/app/router/app_router.dart';
import 'package:flutter_template/src/features/home/presentation/widgets/home_demo_entry_card.dart';

class HomeDemoList extends StatelessWidget {
  const HomeDemoList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        HomeDemoEntryCard(
          title: '首页与个人中心跳转示例',
          description: '演示如何新增一个功能模块、注册路由，并从首页进入个人中心页面。',
          buttonLabel: '进入个人中心',
          onPressed: () {
            Navigator.of(context).pushNamed(AppRouter.profile);
          },
        ),
      ],
    );
  }
}
