// import 'package:flutter/material.dart';
// import 'package:my_ticket/core/theme/appcolor.dart';

// class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
//   CustomAppBar({
//     super.key,
//     this.showSearchBar = false,
//     this.showBackButton = false,
//     this.titleText,
//     this.showProfile = false,
//     this.subtitletext,
//   });
//   String? subtitletext;
//   final bool showSearchBar;
//   final bool showBackButton;
//   String? titleText;
//   final bool showProfile;

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       leadingWidth: 70,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(
//           bottom: Radius.circular(30),
//         ),
//       ),
//       toolbarHeight: 70,
//       backgroundColor: Appcolor.primaryColor,
//       leading: Padding(
//         padding: const EdgeInsets.only(left: 12, top: 10, bottom: 10, right: 0),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(12),
//           child: Image.asset(
//             'assets/images/profile_pic.png',
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//       titleSpacing: 0,
//       title: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "👋 Hello Tanvir!",
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w800,
//               color: Appcolor.whiteColor,
//             ),
//           ),
//           Text(
//             "What event are you heading to?",
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w400,
//               color: Appcolor.whiteColor.withOpacity(0.9),
//             ),
//           ),
//         ],
//       ),
//       actions: [
//         Container(
//           margin: EdgeInsets.only(right: 8),
//           decoration: BoxDecoration(
//             color: Appcolor.whiteColor.withOpacity(0.2),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Image.asset("assets/icons/bell.png"),
//         ),
//         Container(
//           margin: EdgeInsets.only(right: 12),
//           decoration: BoxDecoration(
//             color: Appcolor.whiteColor.withOpacity(0.2),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Image.asset("assets/icons/world_icon.png"),
//         ),
//       ],
//     );
//   }

//   @override
//   Size get preferredSize => Size.fromHeight(showSearchBar ? 140 : 70);
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? titleText;
  final bool showProfile;
  final bool showBackButton;
  final bool showSearchBar;
  final String? subtitleText;
  final VoidCallback? onFilterTap;

  const CustomAppBar({
    super.key,
    this.titleText,
    this.onFilterTap,
    this.subtitleText,
    this.showProfile = false,
    this.showBackButton = false,
    this.showSearchBar = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: showProfile ? 70 : 50,
      leading: buildLeading(context),
      titleSpacing: showBackButton ? 0 : 0,
      title: buildTitle(),
      actions: buildActions(),
      bottom: showSearchBar
          ? PreferredSize(
              preferredSize: Size.fromHeight(60),
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 15),
                child: SearchBar(),
              ),
            )
          : null,
      backgroundColor: Appcolor.primaryColor,
      //toolbarHeight: 70,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
      ),
    );
  }

  Widget? buildLeading(BuildContext context) {
    if (showBackButton) {
      return IconButton(
        icon: Icon(Icons.arrow_back_ios_new,
            color: Appcolor.whiteColor, size: 18),
        onPressed: () => Get.back(),
      );
    } else if (showProfile) {
      return Padding(
        padding: EdgeInsets.only(
          left: 12,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child:
              Image.asset('assets/images/profile_pic.png', fit: BoxFit.cover),
        ),
      );
    }
    return null;
  }

  Widget buildTitle() {
    if (showProfile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("👋 Hello Tanvir!",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Appcolor.whiteColor)),
          Text(subtitleText ?? "What event are you heading to?",
              style: TextStyle(fontSize: 12, color: Appcolor.whiteColor)),
        ],
      );
    }
    return Text(titleText ?? "",
        style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Appcolor.whiteColor));
  }

  List<Widget> buildActions() {
    return [
      actionIcon("assets/icons/bell.png"),
      actionIcon("assets/icons/world_icon.png", isLast: true),
    ];
  }

  Widget actionIcon(String path, {bool isLast = false}) {
    return Container(
      margin: EdgeInsets.only(right: isLast ? 12 : 8),
      padding: EdgeInsets.all(1),
      child: Image.asset(path, width: 24, height: 24),
    );
  }

  Widget SearchBar() {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Search",
          hintStyle: TextStyle(
              color: Appcolor.placeholderColor,
              fontSize: 14,
              fontWeight: FontWeight.w400),
          prefixIcon: SvgPicture.asset(
            "assets/icons/search_icon.svg",
          ).paddingAll(12),
          suffixIcon: Builder(
            builder: (context) => GestureDetector(
              onTap: onFilterTap,
              child: SvgPicture.asset(
                "assets/icons/filter_icon.svg",
              ).paddingAll(12),
            ),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 11),
        ),
      ),
    );
  }

  @override
  Size get preferredSize {
    if (showSearchBar) {
      return Size.fromHeight(120);
    } else if (showProfile) {
      return Size.fromHeight(60);
    } else {
      return Size.fromHeight(55);
    }
  }
}
