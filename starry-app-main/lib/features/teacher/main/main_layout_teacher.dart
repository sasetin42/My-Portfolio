import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/core/components/toast.dart';
import 'package:starry_app/core/logger/logger.dart';

// final GlobalKey<TeacherHomeScreenState> teacherHomeKey = GlobalKey();

class MainLayoutTeacher extends StatefulWidget {
  const MainLayoutTeacher({
    super.key,
    required this.state,
    required this.navigationShell,
  });

  final GoRouterState state;
  final StatefulNavigationShell navigationShell;

  @override
  State<MainLayoutTeacher> createState() => _MainLayoutTeacherState();
}

class _MainLayoutTeacherState extends State<MainLayoutTeacher>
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
          // teacherHomeKey.currentState?.reload();
        } else {
          // Already on home, handle double-tap exit
          await _handleExit();
        }
      },
      child: Scaffold(
        body: NotificationListener<UserScrollNotification>(
          onNotification: (notification) {
            _onScroll(notification);
            return false;
          },
          child: widget.navigationShell,
        ),
        // drawer: MainDrawerTeacher(currentRoute: widget.state.matchedLocation),
        bottomNavigationBar: SizeTransition(
          sizeFactor: _controller,
          axisAlignment: -1.0,
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: const Color(0xFF272648),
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
                      ? Icons.dashboard
                      : Icons.dashboard_outlined,
                ),
                label: "Dashboard",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  currentIndex == 2 ? Icons.class_ : Icons.class_outlined,
                ),
                label: "Classes",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  currentIndex == 3
                      ? Icons.calendar_today
                      : Icons.calendar_today_outlined,
                ),
                label: "Schedule",
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  currentIndex == 4
                      ? Icons.person_rounded
                      : Icons.person_outline_rounded,
                ),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
