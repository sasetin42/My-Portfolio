import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/core/components/toast.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/app/ui/student/shell/drawer.dart';

// final GlobalKey<StudentHomeScreenState> homeKey = GlobalKey();
final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
final GlobalKey<MainLayoutState> bottomNavKey = GlobalKey<MainLayoutState>();

class MainLayout extends StatefulWidget {
  const MainLayout({
    super.key,
    required this.state,
    required this.navigationShell,
  });

  final GoRouterState state;
  final StatefulNavigationShell navigationShell;

  @override
  State<MainLayout> createState() => MainLayoutState();
}

class MainLayoutState extends State<MainLayout>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  DateTime? _lastBackPressTime;

  Future<bool> _handleExit() async {
    DateTime now = DateTime.now();

    if (_lastBackPressTime == null ||
        now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
      _lastBackPressTime = now;

      if (mounted) {
        ToastService.show(context, 'Tap again to exit');
      }

      return false; // don't exit yet
    }
    SystemNavigator.pop(); //  closes the app
    return true; // exit app
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
      value: 1.0, // start visible
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScroll(UserScrollNotification notification) {
    if (notification.direction == ScrollDirection.reverse) {
      _controller.reverse(); // hide
    } else if (notification.direction == ScrollDirection.forward) {
      _controller.forward(); // show
    }
  }

  void _onTap(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

   void goToTab(int index) {
    widget.navigationShell.goBranch(index);
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = widget.navigationShell.currentIndex;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        appLogger.w(
          'system back - didPop: $didPop, currentIndex: $currentIndex',  
        );

        if (didPop) return;

        // If not on home tab, navigate to home
        if (currentIndex != 0) {
          _onTap(0); 
          // homeKey.currentState?.reload();
        } else {
          // Already on home, handle double-tap exit
          await _handleExit();
        }
      },
      child: Scaffold(
        key: scaffoldKey,
        body: NotificationListener<UserScrollNotification>(
          onNotification: (notification) {
            _onScroll(notification);
            return false;
          },
          child: widget.navigationShell,
        ),
        drawer: MainDrawerStudent(currentRoute: widget.state.matchedLocation),
        bottomNavigationBar: SizeTransition(
          sizeFactor: _controller,
          axisAlignment: -1.0,
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.navyBlue,
            // backgroundColor: const Color(0xFF272648),
            selectedItemColor: Colors.white,
            unselectedItemColor: const Color.fromARGB(255, 161, 160, 199),
            currentIndex: currentIndex,
            onTap: _onTap,
            items: [
              BottomNavigationBarItem(
                icon: Icon(
                  currentIndex == 0 ? Icons.home_sharp : Icons.home_outlined,
                ),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  currentIndex == 1
                      ? Icons.person_3
                      : Icons.person_3_outlined,
                ),
                label: "Teacher",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  currentIndex == 2 ? Icons.library_books : Icons.library_books_outlined,
                ),
                label: "My Class",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  currentIndex == 3
                      ? Icons.bookmark_add_rounded
                      : Icons.bookmark_add_outlined,
                ),
                label: "Wishlist",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  currentIndex == 4
                      ? Icons.manage_accounts_rounded
                      : Icons.manage_accounts_outlined,
                ),
                label: "Account",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
