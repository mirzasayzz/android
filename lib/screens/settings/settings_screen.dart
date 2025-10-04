import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/breakpoints.dart';
import '../../core/utils/extensions.dart';
import 'components/api_keys_section.dart';
import 'components/appearance_section.dart';
import 'components/general_section.dart';
import 'components/privacy_section.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  final List<_SettingsTab> _tabs = [
    _SettingsTab(
      title: 'General',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
    ),
    _SettingsTab(
      title: 'API Keys',
      icon: Icons.key_outlined,
      selectedIcon: Icons.key,
    ),
    _SettingsTab(
      title: 'Appearance',
      icon: Icons.palette_outlined,
      selectedIcon: Icons.palette,
    ),
    _SettingsTab(
      title: 'Privacy',
      icon: Icons.shield_outlined,
      selectedIcon: Icons.shield,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _selectedIndex = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      title: const Text(AppConstants.appName),
      drawer: context.isMobile ? _buildDrawer(context) : null,
      body: context.isDesktop
          ? _buildDesktopLayout()
          : _buildMobileLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        // Sidebar
        SizedBox(
          width: 280,
          child: _buildSidebar(),
        ),
        const VerticalDivider(width: 1),
        // Content
        Expanded(
          child: _buildContent(),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildTabBar(),
        const Divider(height: 1),
        Expanded(child: _buildContent()),
      ],
    );
  }

  Widget _buildSidebar() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _tabs.length,
      itemBuilder: (context, index) {
        final tab = _tabs[index];
        final isSelected = index == _selectedIndex;

        return ListTile(
          selected: isSelected,
          leading: Icon(
            isSelected ? tab.selectedIcon : tab.icon,
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.onSurfaceVariant,
          ),
          title: Text(tab.title),
          onTap: () {
            setState(() {
              _selectedIndex = index;
              _tabController.animateTo(index);
            });
          },
        );
      },
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: _tabController,
      isScrollable: true,
      tabs: _tabs
          .map((tab) => Tab(
                icon: Icon(tab.icon),
                text: tab.title,
              ))
          .toList(),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.settings,
                    size: 48,
                    color: context.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Settings',
                    style: context.textTheme.headlineSmall,
                  ),
                ],
              ),
            ),
            Expanded(child: _buildSidebar()),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return TabBarView(
      controller: _tabController,
      children: const [
        GeneralSection(),
        ApiKeysSection(),
        AppearanceSection(),
        PrivacySection(),
      ],
    );
  }
}

class _SettingsTab {
  final String title;
  final IconData icon;
  final IconData selectedIcon;

  _SettingsTab({
    required this.title,
    required this.icon,
    required this.selectedIcon,
  });
}
