import 'package:flutter/material.dart';
import 'package:petzon/utils/widgets/globalappbar.dart';

class VetHome extends StatelessWidget {
  const VetHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlobalAppBar(
        icon1item: 'search',
        icon2item: 'notification',
        icon1: 'asset/appbar/searchh.png',
        icon2: 'asset/appbar/notifictaions.png',
      ),
    );
  }
}
