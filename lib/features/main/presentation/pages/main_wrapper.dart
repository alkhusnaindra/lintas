import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainWrapper extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const MainWrapper({super.key, required this.navigationShell});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  void _goBranch(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody:
          true, // Needed for floating effect if we had a transparent background bar
      body: widget.navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            if (Theme.of(context).brightness == Brightness.light)
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: NavigationBar(
            height: 70, // Slightly taller for modern look
            elevation: 0,
            backgroundColor: Theme.of(context).cardColor,
            indicatorColor:
                Colors.transparent, // No background for active icons
            selectedIndex: widget.navigationShell.currentIndex,
            destinations: [
              NavigationDestination(
                icon: Icon(
                  Icons.home_outlined,
                  color: Theme.of(context).hintColor,
                ),
                selectedIcon: const Icon(Icons.home, color: Color(0xFFFF3A44)),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(
                  Icons.search_outlined,
                  color: Theme.of(context).hintColor,
                ),
                selectedIcon: const Icon(
                  Icons.search,
                  color: Color(0xFFFF3A44),
                ),
                label: 'Search',
              ),
              NavigationDestination(
                icon: Icon(
                  Icons.bookmark_border_outlined,
                  color: Theme.of(context).hintColor,
                ),
                selectedIcon: const Icon(
                  Icons.bookmark,
                  color: Color(0xFFFF3A44),
                ),
                label: 'Saved',
              ),
              NavigationDestination(
                icon: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).hintColor.withOpacity(0.3),
                      width: 2,
                    ),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://picsum.photos/seed/user/200/200',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                selectedIcon: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFFF3A44),
                      width: 2,
                    ),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://picsum.photos/seed/user/200/200',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                label: 'Profile',
              ),
            ],
            onDestinationSelected: _goBranch,
            labelBehavior:
                NavigationDestinationLabelBehavior.alwaysHide, // Cleaner look
          ),
        ),
      ),
    );
  }
}
