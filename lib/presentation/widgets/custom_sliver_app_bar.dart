// import 'package:flutter/material.dart';
// import 'package:off_side/core/utils/app_colors_utls.dart';

// class CustomeSliverAppBar extends StatelessWidget {
//   final TabController tabController;
//   const CustomeSliverAppBar({super.key, required this.tabController});

//   @override
//   Widget build(BuildContext context) {
//     return SliverAppBar(
//       backgroundColor: AppColorsUtls.primaryColor,
//       pinned: true,
//       title: Row(
//         children: [
//           Image.asset('assets/images/football.png', height: 40),
//           SizedBox(width: 10),

//           Text('OffSide', style: TextStyle(fontSize: 25, color: Colors.white)),
//         ],
//       ),
//       actions: [
//         IconButton(
//           onPressed: () {},
//           icon: Icon(Icons.search),
//           color: Colors.white,
//           iconSize: 40,
//         ),
//       ],

//       bottom: TabBar(
//         controller: tabController,
//         labelColor: Colors.white,
//         indicatorColor: Colors.white,
//         // dividerColor: Colors.transparent,
//         overlayColor: WidgetStateColor.resolveWith(
//           (states) => Colors.white.withAlpha(20),
//         ),

//         tabs: [
//           Tab(text: "Yasterday"),
//           Tab(text: "Today"),
//           Tab(text: "Tomorrow"),
//         ],
//       ),
//     );
//   }
// }
