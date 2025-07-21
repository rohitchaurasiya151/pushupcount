// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart';
// import 'package:parag_s_application/core/app_export.dart';
// import 'package:parag_s_application/core/utils/app_string.dart';
// import 'package:parag_s_application/widgets/custom_image_view.dart';

// class SubscriptionScreen extends StatelessWidget {
//   const SubscriptionScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: appTheme.colorF9FAFB,
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.all(16.sp),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 GestureDetector(
//                     onTap: () => Navigator.of(context).pop(),
//                     child: Padding(
//                       padding: EdgeInsets.only(right: 4.w, top: 2.h),
//                       child: CustomImageView(
//                         imagePath: ImageConstant.closeIcon,
//                       ),
//                     )),
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 12.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       SizedBox(height: 19.h),
//                       Text(
//                         AppStrings.subscriptionTitle,
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 34.sp,
//                           fontWeight: FontWeight.w700,
//                           color: const Color(0xff1F2F67),
//                         ),
//                       ),
//                       SizedBox(height: 8.h),
//                       Text(
//                         AppStrings.subscriptionSubtitle,
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 14.sp,
//                           color: const Color(0xFF667085),
//                         ),
//                       ),
//                       SizedBox(height: 34.h),
//                       Align(alignment: Alignment.center, child: featureList()),
//                       SizedBox(height: 32.h),
//                       subscribeButton(),
//                       SizedBox(height: 12.h),
//                       Text(
//                         AppStrings.freeTrialNote,
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 14.sp,
//                           color: const Color(0xFF667085),
//                         ),
//                       ),
//                       SizedBox(height: 16.h),
//                       GestureDetector(
//                         onTap: () {},
//                         child: Text(
//                           AppStrings.restorePurchase,
//                           style: TextStyle(
//                             fontSize: 18.sp,
//                             color: Colors.black,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 24.h),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget featureList() {
//     final features = [
//       {
//         "icon": ImageConstant.doneSvg,
//         "title": AppStrings.personalizedPlans,
//         "desc": AppStrings.personalizedPlansDesc,
//         "active": true,
//       },
//       {
//         "icon": ImageConstant.notificationSvg,
//         "title": AppStrings.workoutReminders,
//         "desc": AppStrings.workoutRemindersDesc,
//         "active": true,
//       },
//       {
//         "icon": ImageConstant.starSvg,
//         "title": AppStrings.progressTracking,
//         "desc": AppStrings.progressTrackingDesc,
//         "active": true,
//       },
//     ];

//     return Column(
//       children: List.generate(features.length, (index) {
//         final item = features[index];
//         const double iconSize = 40;
//         const double lineWidth = 3;
//         final double lineOffset = (iconSize / 2) - (lineWidth / 2);

//         return Stack(
//           children: [
//             Positioned(
//               top: 0,
//               bottom: index == features.length - 1 ? 24.h : 0,
//               left: lineOffset.w,
//               child: Container(
//                 width: lineWidth.w,
//                 color: index == features.length - 1
//                     ? appTheme.colorC5DDFF.withOpacity(0.4)
//                     : appTheme.colorC5DDFF,
//               ),
//             ),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   width: iconSize.w,
//                   height: iconSize.h,
//                   child: CustomImageView(
//                     imagePath: "${item['icon']}",
//                   ),
//                 ),
//                 SizedBox(width: 12.w),
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.only(bottom: 24.h, top: 12.h),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "${item['title']!}",
//                           style: TextStyle(
//                             fontSize: 16.sp,
//                             fontWeight: FontWeight.w600,
//                             color: appTheme.color1F2F67,
//                           ),
//                         ),
//                         SizedBox(height: 4.h),
//                         Text(
//                           "${item['desc']!}",
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             color: appTheme.colorFF6670,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         );
//       }),
//     );
//   }

//   Widget subscribeButton() {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         width: double.infinity,
//         padding: EdgeInsets.symmetric(vertical: 16.h),
//         decoration: BoxDecoration(
//           color: const Color(0xFF2563EB),
//           borderRadius: BorderRadius.circular(12.r),
//         ),
//         child: Center(
//           child: Text(
//             AppStrings.startSubscriptionButton,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 20.sp,
//               color: Color(0xFFFFFFFF),
//               fontWeight: FontWeight.w600,
//               height: 1.4,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// lib/screens/subscription_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/presentation/setting/setting_screen.dart';
import 'package:parag_s_application/presentation/subscription/controller/subscription_controller.dart';

class SubscriptionScreen extends StatelessWidget {
  final SubscriptionController controller = Get.find<SubscriptionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Choose a Plan")),
      body: Obx(() {
        if (!controller.isAvailable.value) {
          return Center(child: Text("Store unavailable"));
        }

        if (controller.products.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return Card(
              child: ListTile(
                title: Text(product.title),
                subtitle: Text(product.description),
                trailing: Text(product.price),
                onTap: () {
                  controller.buyProduct(product);
                },
              ),
            );
          },
        );
      }),
      bottomNavigationBar: Obx(() {
        return controller.isSubscribed.value
            ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  child: Text("Continue"),
                  onPressed: () {
                    Get.to(() => SettingsScreen());
                  },
                ),
              )
            : SizedBox();
      }),
    );
  }
}
