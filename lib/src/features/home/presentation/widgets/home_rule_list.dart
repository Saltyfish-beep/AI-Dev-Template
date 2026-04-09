import 'package:flutter/material.dart';

class HomeRuleList extends StatelessWidget {
  const HomeRuleList({super.key});

  static const List<String> _rules = <String>[
    '新增业务代码放进 features，不要直接写进 main.dart。',
    '扩展某个目录前，先阅读离它最近的 README。',
    '默认优先使用 final 和 const，避免可变全局状态。',
    '共享组件保持通用，功能专属组件留在模块内部。',
    '文件在一屏内难以快速理解时，就应该考虑拆分。',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _rules
          .map(
            (String rule) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.check_circle_outline,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(rule),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
