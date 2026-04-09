import 'package:flutter/material.dart';

class ProfileSummaryCard extends StatelessWidget {
  const ProfileSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      children: <Widget>[
        CircleAvatar(
          radius: 32,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Text(
            '演',
            style: textTheme.headlineSmall,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '演示账号',
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'UID: demo_profile_001',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 4),
              Text(
                '用于展示功能模块独立建模与页面跳转能力。',
                style: textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
