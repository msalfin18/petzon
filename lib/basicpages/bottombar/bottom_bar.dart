import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:petzon/basicpages/home.dart';
import 'package:petzon/basicpages/profilepage.dart';
import 'package:petzon/ecommerce/views/e_com_home.dart';
import 'package:petzon/petparent/views/vet_hom.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';

class HomebottomBar extends StatefulWidget {
  final int? navindex;

  const HomebottomBar({super.key, this.navindex});

  @override
  State<HomebottomBar> createState() => _HomebottomBarState();
}

class _HomebottomBarState extends State<HomebottomBar> {
  late int selectedIndex;
  PageController? _pageController;

  final List<Widget> screens = [
    HomeScreen(),
    VetHome(),
    EcomHome(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.navindex ?? 0;
    _pageController = PageController(initialPage: selectedIndex);
  }

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
    _pageController?.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  // 🔹 Custom icon builder with line indicator
  Widget buildNavIcon(AssetImage icon, int index) {
    bool isSelected = selectedIndex == index;
    return Padding(
      padding: EdgeInsets.all(AppPadding.small(context)),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.whiteColor : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: EdgeInsets.all(12),

          child: ImageIcon(
            size: AppIconSize.huge(context),
            icon,
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.textSecondaryLight,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      top: false,
      left: true,
      child: Scaffold(
        // appBar: GlobalAppbar(),
        extendBody: true,
        backgroundColor: Colors.white,
        body: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          children: screens,
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.large(context),
            vertical: AppPadding.medium(context),
          ),
          child: ClipRRect(
            borderRadius: AppCurves.extraLarge(context),
            child: BottomNavigationBar(
              backgroundColor: AppColors.primaryColor,
              elevation: 0,
              iconSize: 35,
              currentIndex: selectedIndex,
              onTap: onItemTapped,
              selectedItemColor: AppColors.primaryColor,
              unselectedItemColor: AppColors.textSecondaryLight,
              type: BottomNavigationBarType.fixed,

              // 🔥 ADD THESE LINES
              showSelectedLabels: false,
              showUnselectedLabels: false,
              selectedFontSize: 0,
              unselectedFontSize: 0,

              items: [
                BottomNavigationBarItem(
                  icon: buildNavIcon(
                    const AssetImage('asset/homeicons/home.png'),
                    0,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: buildNavIcon(
                    const AssetImage('asset/homeicons/vetpms.png'),
                    1,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: buildNavIcon(
                    const AssetImage('asset/homeicons/shop.png'),
                    2,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: buildNavIcon(
                    const AssetImage('asset/homeicons/profile.png'),
                    3,
                  ),
                  label: '',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
