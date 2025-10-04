import 'package:flutter/material.dart';

/// Responsive breakpoints for different screen sizes
class Breakpoints {
  // Breakpoint values
  static const double mobile = 600;
  static const double tablet = 768;
  static const double desktop = 1024;
  static const double largeDesktop = 1440;

  // Check screen size
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobile;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobile && width < desktop;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktop;
  }

  static bool isLargeDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= largeDesktop;
  }

  // Get current device type
  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobile) return DeviceType.mobile;
    if (width < desktop) return DeviceType.tablet;
    if (width < largeDesktop) return DeviceType.desktop;
    return DeviceType.largeDesktop;
  }

  // Responsive values
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
    T? largeDesktop,
  }) {
    final deviceType = getDeviceType(context);
    switch (deviceType) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
      case DeviceType.largeDesktop:
        return largeDesktop ?? desktop ?? tablet ?? mobile;
    }
  }
}

enum DeviceType {
  mobile,
  tablet,
  desktop,
  largeDesktop,
}

/// Extension for responsive values
extension ResponsiveExtension on BuildContext {
  bool get isMobile => Breakpoints.isMobile(this);
  bool get isTablet => Breakpoints.isTablet(this);
  bool get isDesktop => Breakpoints.isDesktop(this);
  bool get isLargeDesktop => Breakpoints.isLargeDesktop(this);

  DeviceType get deviceType => Breakpoints.getDeviceType(this);

  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  // Responsive padding
  EdgeInsets get responsivePadding {
    return EdgeInsets.all(
      Breakpoints.value(
        this,
        mobile: 16,
        tablet: 24,
        desktop: 32,
        largeDesktop: 48,
      ),
    );
  }

  // Responsive max width for content
  double get maxContentWidth {
    return Breakpoints.value(
      this,
      mobile: screenWidth,
      tablet: 720,
      desktop: 960,
      largeDesktop: 1200,
    );
  }
}

/// Responsive widget builder
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceType deviceType) builder;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return builder(context, context.deviceType);
  }
}

/// Adaptive scaffold for responsive layouts
class AdaptiveScaffold extends StatefulWidget {
  final Widget? title;
  final Widget body;
  final Widget? drawer;
  final Widget? endDrawer;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? topBar;
  final Widget? rail;
  final double drawerWidth;

  const AdaptiveScaffold({
    super.key,
    this.title,
    required this.body,
    this.drawer,
    this.endDrawer,
    this.actions,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.topBar,
    this.rail,
    this.drawerWidth = 280,
  });

  @override
  State<AdaptiveScaffold> createState() => _AdaptiveScaffoldState();
}

class _AdaptiveScaffoldState extends State<AdaptiveScaffold> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _railAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _railAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.isDesktop || context.isLargeDesktop) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deviceType = context.deviceType;

    if (deviceType == DeviceType.mobile) {
      return Scaffold(
        appBar: widget.title != null
            ? AppBar(
                title: widget.title,
                actions: widget.actions,
              )
            : (widget.topBar as PreferredSizeWidget?),
        drawer: widget.drawer,
        endDrawer: widget.endDrawer,
        body: widget.body,
        floatingActionButton: widget.floatingActionButton,
        bottomNavigationBar: widget.bottomNavigationBar,
      );
    }

    final showRail = deviceType == DeviceType.tablet && widget.rail != null;
    final showDrawer = deviceType == DeviceType.desktop || deviceType == DeviceType.largeDesktop;

    return Scaffold(
      body: Row(
        children: [
          if (showRail) ...[
            SizeTransition(
              sizeFactor: _railAnimation,
              axis: Axis.horizontal,
              child: Container(
                width: 72,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  border: Border(
                    right: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.6)),
                  ),
                ),
                child: widget.rail,
              ),
            )
          ] else if (showDrawer && widget.drawer != null) ...[
            SizeTransition(
              sizeFactor: _railAnimation,
              axis: Axis.horizontal,
              child: Container(
                width: widget.drawerWidth,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  border: Border(
                    right: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.6)),
                  ),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      color: Theme.of(context).shadowColor,
                    ),
                  ],
                ),
                child: widget.drawer,
              ),
            ),
          ],
          Expanded(
            child: Column(
              children: [
                if (widget.topBar != null)
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: widget.topBar,
                  )
                else if (widget.title != null || widget.actions != null)
                  AppBar(
                    title: widget.title,
                    actions: widget.actions,
                    automaticallyImplyLeading: false,
                  ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: widget.body,
                  ),
                ),
              ],
            ),
          ),
          if (showDrawer && widget.endDrawer != null)
            SizeTransition(
              sizeFactor: _railAnimation,
              axis: Axis.horizontal,
              child: Container(
                width: widget.drawerWidth,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  border: Border(
                    left: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.6)),
                  ),
                ),
                child: widget.endDrawer,
              ),
            ),
        ],
      ),
      floatingActionButton: widget.floatingActionButton,
    );
  }
}
