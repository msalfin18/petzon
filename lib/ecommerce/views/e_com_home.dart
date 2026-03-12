import 'package:flutter/material.dart';
import 'package:petzon/utils/widgets/globalappbar.dart';

class EcomHome extends StatelessWidget {
  const EcomHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlobalAppBar(
        icon1item: 'favorite',
        icon2item: 'cart',
        icon1: 'asset/appbar/fav.png',
        icon2: 'asset/appbar/cart.png',
      ),
    );
  }
}
