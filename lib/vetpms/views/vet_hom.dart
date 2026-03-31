import 'package:flutter/material.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/widgets/globalappbar.dart';
import 'package:petzon/vetpms/views/recent_visit.dart';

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

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context),vertical: AppPadding.large(context)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: RecentVisit(),
            ),
          ],
        ),
      ),
    );
  }
}
