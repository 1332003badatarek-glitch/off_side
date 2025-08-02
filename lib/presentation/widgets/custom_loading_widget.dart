import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:off_side/core/utils/app_colors_utls.dart';
// import 'package:off_side/presentation/widgets/finished_match_item.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomLoadingWidget extends StatelessWidget {
  const CustomLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    log('skeltonizer');
    return Skeletonizer(
      enabled: true,
      enableSwitchAnimation: true,

      containersColor: AppColorsUtls.primaryColor,
      // ignoreContainers: true,
      effect: ShimmerEffect(
        baseColor: Colors.grey,
        highlightColor: Colors.white,

        duration: Duration(seconds: 5),
      ),

      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: NeverScrollableScrollPhysics(),
        itemCount: 4,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: MediaQuery.sizeOf(context).height * 1 / 6,
              width: MediaQuery.sizeOf(context).width,
              decoration: BoxDecoration(
                color: AppColorsUtls.primaryColor,

                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8, left: 8, top: 8),
                    child: Text('league neam ', style: TextStyle(fontSize: 20)),
                  ),

                  Divider(color: AppColorsUtls.backgroundColor),

                  Text('league neam  ', style: TextStyle(fontSize: 20)),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width * 1 / 3,
                            child: Text(
                              'Home team',
                              style: TextStyle(fontSize: 20),
                            ),
                          ),

                          Card(),

                          SizedBox(
                            width: MediaQuery.sizeOf(context).width * 1 / 3,
                            child: Text(
                              'away Team',
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
