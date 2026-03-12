// import 'package:petzon/main.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/scheduler.dart';

// void showOverlay({
//   required Widget child,
//   Duration visibleDuration = const Duration(milliseconds: 800),
// }) {
//   void insert() {
//     final navigatorState = AppNavigator.toastNavigatorKey.currentState;

//     if (navigatorState == null) return;

//     final overlay = navigatorState.overlay;
//     if (overlay == null) return;

//     late OverlayEntry entry;

//     entry = OverlayEntry(
//       builder: (_) => Stack(
//         children: [
//           Positioned.fill(
//             child: IgnorePointer(
//               ignoring: true,
//               child: Container(color: Colors.transparent),
//             ),
//           ),
//           child,
//         ],
//       ),
//     );

//     overlay.insert(entry);

//     Future.delayed(visibleDuration, () {
//       try {
//         entry.remove();
//       } catch (_) {}
//     });
//   }

//   SchedulerBinding.instance.addPostFrameCallback((_) {
//     insert();
//   });
// }
