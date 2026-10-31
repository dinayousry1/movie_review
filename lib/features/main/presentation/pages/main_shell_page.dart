import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../movies/presentation/cubit/explore_cubit.dart';
import '../../../movies/presentation/cubit/home_cubit.dart';
import '../../../movies/presentation/pages/explore_page.dart';
import '../../../movies/presentation/pages/home_page.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../watchlist/presentation/pages/watchlist_page.dart';

/// Bottom-navigation host for Home, Explore, Watchlist and Profile.
class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  static const _exploreTab = 1;

  int _index = 0;

  // Tabs are built on first visit, so Explore loads after Home has seeded the catalog.
  final _visited = <int>{0};

  void _select(int index) => setState(() {
        _index = index;
        _visited.add(index);
      });

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomePage(onSearchTap: () => _select(_exploreTab)),
      const ExplorePage(),
      WatchlistPage(onExplore: () => _select(_exploreTab)),
      const ProfilePage(),
    ];

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<HomeCubit>()..load()),
        BlocProvider(create: (_) => sl<ExploreCubit>()..load()),
        BlocProvider(create: (_) => sl<ProfileCubit>()..start()),
      ],
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: [
            for (var i = 0; i < tabs.length; i++)
              _visited.contains(i) ? tabs[i] : const SizedBox.shrink(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _select,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore_rounded),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_border_rounded),
              selectedIcon: Icon(Icons.bookmark_rounded),
              label: 'Watchlist',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
