import 'package:flutter/material.dart';

import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import 'job_description_tab.dart';
import 'resume_tab.dart';

/// Resume analysis and job-description analysis, side by side as two tabs.
class ResumeHubScreen extends StatelessWidget {
  final int initialTab;
  const ResumeHubScreen({super.key, this.initialTab = 0});

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 2,
        initialIndex: initialTab,
        child: Column(children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
                context.pagePadding, Gaps.md, context.pagePadding, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  tabs: const [
                    Tab(icon: Icon(Icons.description_outlined), text: 'My resume'),
                    Tab(icon: Icon(Icons.work_outline), text: 'Job description'),
                  ],
                ),
              ),
            ),
          ),
          Divider(height: 1, color: context.colors.outlineVariant),
          const Expanded(
            child: TabBarView(
              physics: NeverScrollableScrollPhysics(),
              children: [ResumeTab(), JobDescriptionTab()],
            ),
          ),
        ]),
      );
}
