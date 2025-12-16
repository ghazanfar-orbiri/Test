/// Bottom navigation bar component for Orbiri apps
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavigationItem {
  final String assetPath;
  final String label;
  final String route;
  final bool preserveOriginalColor;

  const NavigationItem({
    required this.assetPath,
    required this.label,
    required this.route,
    this.preserveOriginalColor = false,
  });
}

class MainNavigationScreen extends StatelessWidget {
  final Color? selectedColor;
  final Color? unselectedColor;
  final double iconSize;
  final double labelFontSize;
  final List<NavigationItem> navigationItems;
  final int initialIndex;

  const MainNavigationScreen({
    super.key,
    required this.navigationItems,
    this.selectedColor,
    this.unselectedColor,
    this.iconSize = 24,
    this.labelFontSize = 12,
    this.initialIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    final NavbarController controller = Get.put(
      NavbarController(
        navigationItems: navigationItems,
        initialIndex: initialIndex,
      ),
      tag: 'main_nav',
    );
    final theme = Theme.of(context);

    return Obx(() => Scaffold(
          body: Navigator(
            key: Get.nestedKey(1),
            initialRoute: navigationItems[controller.activeMenu.value].route,
            onGenerateRoute: (settings) {
              for (var item in navigationItems) {
                if (item.route == settings.name) {
                  final getPage = Get.routeTree.matchRoute(item.route).route;
                  Transition transition = Transition.noTransition;
                  if (controller.previousIndex.value != -1) {
                    final currentIndex = navigationItems
                        .indexWhere((i) => i.route == settings.name);
                    if (currentIndex > controller.previousIndex.value) {
                      transition = Transition.rightToLeft;
                    } else if (currentIndex < controller.previousIndex.value) {
                      transition = Transition.leftToRight;
                    }
                  }
                  return GetPageRoute(
                    settings: settings,
                    page: getPage!.page,
                    binding: getPage.binding,
                    bindings: getPage.bindings,
                    transition: transition,
                    transitionDuration: const Duration(milliseconds: 300),
                  );
                }
              }
              return null;
            },
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: theme.shadowColor,
                  blurRadius: 1,
                ),
              ],
            ),
            child: SafeArea(
              child: Container(
                height: 70,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(
                    navigationItems.length,
                    (index) => _buildNavItem(
                      context: context,
                      controller: controller,
                      index: index,
                      item: navigationItems[index],
                      selectedColor: selectedColor,
                      unselectedColor: unselectedColor,
                      iconSize: iconSize,
                      labelFontSize: labelFontSize,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ));
  }

  Widget _buildNavItem({
    required BuildContext context,
    required NavbarController controller,
    required int index,
    required NavigationItem item,
    required Color? selectedColor,
    required Color? unselectedColor,
    required double iconSize,
    required double labelFontSize,
  }) {
    final theme = Theme.of(context);

    return Obx(() {
      final isSelected = controller.activeMenu.value == index;

      final Color selectedColorFinal =
          selectedColor ?? theme.colorScheme.primary;
      final Color unselectedColorFinal =
          unselectedColor ?? theme.colorScheme.onSurface.withOpacity(0.6);

      final Color? iconColor = item.preserveOriginalColor && isSelected
          ? null
          : (isSelected ? selectedColorFinal : unselectedColorFinal);

      final labelColor = isSelected ? selectedColorFinal : unselectedColorFinal;

      return Expanded(
        child: InkWell(
          onTap: () => controller.changeActiveMenu(index),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                item.assetPath,
                width: iconSize,
                height: iconSize,
                color: iconColor,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.error_outline,
                    size: iconSize,
                    color: iconColor,
                  );
                },
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: labelColor,
                  fontSize: labelFontSize,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class NavbarController extends GetxController {
  final List<NavigationItem> navigationItems;
  final int initialIndex;

  late var activeMenu = initialIndex.obs;
  late var previousIndex = (-1).obs;

  NavbarController({
    required this.navigationItems,
    this.initialIndex = 0,
  });

  void changeActiveMenu(int index) {
    if (activeMenu.value != index) {
      previousIndex.value = activeMenu.value;
      activeMenu.value = index;
      Get.offAllNamed(navigationItems[index].route, id: 1);
    }
  }
}
