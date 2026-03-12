import 'package:flutter/material.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/widgets/globalappbar.dart';
import 'package:petzon/utils/widgets/searchbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlobalAppBar(
        icon1item: 'cart',
        icon2item: 'notification',
        icon1: 'asset/appbar/cart.png',
        icon2: 'asset/appbar/notifictaions.png',
      ),
      body: Padding(
        padding: EdgeInsets.all(AppPadding.medium(context)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [GlobalSearchBar()],
        ),
      ),
    );
  }
}
