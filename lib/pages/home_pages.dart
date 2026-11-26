import 'package:flutter/material.dart';
import 'package:jsonplaceholder/pages/tabs/posts_tab.dart';
import 'package:jsonplaceholder/pages/tabs/comments_tab.dart';
import 'package:jsonplaceholder/pages/tabs/albums_tab.dart';
import 'package:jsonplaceholder/pages/tabs/users_tab.dart';
import 'package:jsonplaceholder/pages/tabs/photos_tab.dart';
import 'package:jsonplaceholder/pages/tabs/todos_tab.dart';

class HomePages extends StatelessWidget {
  const HomePages({super.key});

  static const _tabs = <_TabItem>[
    _TabItem('Posts', Icons.article_outlined, Icons.article),
    _TabItem('Comments', Icons.comment_outlined, Icons.comment),
    _TabItem('Albums', Icons.album_outlined, Icons.album),
    _TabItem('Users', Icons.people_outline, Icons.people),
    _TabItem('Photos', Icons.photo_outlined, Icons.photo),
    _TabItem('Todos', Icons.checklist_outlined, Icons.checklist),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        backgroundColor: scheme.surface,
        appBar: AppBar(
          centerTitle: false,
          toolbarHeight: 76,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: scheme.tertiary,
                  border: Border.all(color: scheme.onTertiary, width: 2),
                ),
                child: Icon(
                  Icons.api_rounded,
                  size: 22,
                  color: scheme.onTertiary,
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'JSON PLACEHOLDER',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.1,
                    ),
                  ),
                  Text(
                    'PUBLIC DATA ARCHIVE  /  VOL. 01',
                    style: TextStyle(
                      color: scheme.tertiary,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(
                  bottom: BorderSide(color: scheme.onSurface, width: 2),
                  top: BorderSide(color: scheme.tertiary, width: 4),
                ),
              ),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.fromLTRB(8, 3, 8, 0),
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorPadding: const EdgeInsets.symmetric(vertical: 5),
                indicator: BoxDecoration(
                  color: scheme.tertiary,
                  border: Border.all(color: scheme.onSurface, width: 1.5),
                ),
                labelColor: scheme.onSurface,
                unselectedLabelColor: scheme.onSurface.withValues(alpha: 0.65),
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
                labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                tabs: _tabs
                    .map(
                      (t) => Tab(
                        height: 46,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(t.icon, size: 17),
                              const SizedBox(width: 7),
                              Text(t.label.toUpperCase()),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ),
        body: const TabBarView(
          physics: BouncingScrollPhysics(),
          children: [
            PostsTab(),
            CommentsTab(),
            AlbumsTab(),
            UsersTab(),
            PhotosTab(),
            TodosTab(),
          ],
        ),
      ),
    );
  }
}

class _TabItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  const _TabItem(this.label, this.icon, this.activeIcon);
}
