import 'package:eagle_wind_starter/modules/home/home.dart';
import 'package:eagle_wind_starter/modules/tabs/bottom_tab_item.dart';
import 'package:eagle_wind_starter/modules/tabs/bottom_tab_type.dart';
import 'package:eagle_wind_starter/modules/tabs/cubit/bottom_tabs_cubit.dart';
import 'package:eagle_wind_starter/themes/themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Tabs extends StatelessWidget {
  const Tabs({super.key});

  @override
  Widget build(BuildContext context) {
    var bottomTabBarItems = _buildBottomTabs();
    var tabsWidgets = _buildTabWidgets(bottomTabBarItems);

    return BlocProvider(
      create: (_) => BottomTabsCubit(
        tabs: bottomTabBarItems.map((item) => item.tabType).toList(),
      ),
      child: BlocConsumer<BottomTabsCubit, BottomTabsState>(
        listener: (context, state) {
          if (state is ResetAllTabsSuccess) {
            bottomTabBarItems = _buildBottomTabs();
            tabsWidgets = _buildTabWidgets(bottomTabBarItems);
          }
        },
        buildWhen: (previous, current) => current is ResetAllTabsSuccess,
        builder: (context, state) {
          return BlocBuilder<BottomTabsCubit, BottomTabsState>(
            buildWhen: (previous, current) =>
                previous.selectedTab != current.selectedTab,
            builder: (context, state) {
              final tabsCubit = context.read<BottomTabsCubit>();
              final selectedTabIndex = state.tabs.indexOf(state.selectedTab);

              if (tabsWidgets[state.selectedTab] is SizedBox) {
                tabsWidgets[state.selectedTab] =
                    bottomTabBarItems[selectedTabIndex].builder(context);
              }

              return Scaffold(
                resizeToAvoidBottomInset: false,
                body: IndexedStack(
                  index: selectedTabIndex,
                  children: tabsWidgets.values.toList(),
                ),
                bottomNavigationBar: bottomTabBarItems.length > 1
                    ? Container(
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: ColorPalette.gunmetal.shade50,
                              width: 1,
                            ),
                          ),
                        ),
                        child: BottomNavigationBar(
                          type: BottomNavigationBarType.fixed,
                          backgroundColor: ColorPalette.white,
                          items: bottomTabBarItems
                              .map(_buildBottomNavigationBarItem)
                              .toList(),
                          currentIndex: selectedTabIndex,
                          onTap: (index) =>
                              tabsCubit.selectTab(state.tabs[index]),
                          selectedItemColor: ColorPalette.primary,
                          selectedLabelStyle: EWTextStyles.smallSemiBold,
                          unselectedItemColor: ColorPalette.gunmetal.shade200,
                          unselectedLabelStyle: EWTextStyles.small,
                        ),
                      )
                    : null,
              );
            },
          );
        },
      ),
    );
  }
}

List<BottomTabBarItem> _buildBottomTabs() {
  return [
    BottomTabBarItem(
      tabType: BottomTabType.home,
      title: 'Home',
      icon: const Icon(Icons.home_outlined),
      activeIcon: const Icon(Icons.home),
      label: 'Home',
      builder: (_) => Home(),
    ),
  ];
}

Map<BottomTabType, Widget> _buildTabWidgets(List<BottomTabBarItem> items) {
  return {for (final item in items) item.tabType: const SizedBox.shrink()};
}

BottomNavigationBarItem _buildBottomNavigationBarItem(BottomTabBarItem item) {
  return BottomNavigationBarItem(
    icon: item.icon,
    activeIcon: item.activeIcon,
    label: item.label,
  );
}
