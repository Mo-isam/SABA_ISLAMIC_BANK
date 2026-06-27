import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
// import 'package:flutter/rendering.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:testflutter/appicons_icons.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

void main() {
  runApp(
    MaterialApp(
      // theme: ThemeData(
      //   colorScheme: ColorScheme.fromSeed(
      //     seedColor: const Color.fromRGBO(248, 250, 251, 1),
      //     brightness: Brightness.light,
      //   ),
      // ),
      home: Padding(padding: const EdgeInsets.all(0.0), child: MyApp()),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: true,
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // !\\\\\\\\\\\\\\\\القسم الاول\\\\\\\\\\\\\\\\\\\\
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,

              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(64, 64, 64, 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.asset(
                      'assets/ficons/User 1.svg',

                      colorFilter: ColorFilter.mode(
                        const Color.fromRGBO(64, 64, 64, 0.5),
                        // rgba(64, 64, 64, 0.5)
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 6),
                SizedBox(
                  height: 50,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bashar Sharaf Alsarori",
                        style: TextStyle(
                          color: AppColors.primaryTextColor,
                          fontWeight: FontWeight.w700, // Bold
                          fontSize: 12.0, // 12pt
                          letterSpacing: 0.0, // 0pt (AV)
                          height: 1.5, // Line height calculation (18 / 12)
                        ),
                      ),

                      Text(
                        "Saba African Bank",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.secondaryTextColor,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.0, // 0pt (AV)
                          height: 1.8,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                SizedBox(
                  width: 25,
                  height: 25,
                  child: IconButton(
                    onPressed: () {},
                    padding: EdgeInsets.zero,

                    constraints: BoxConstraints(maxHeight: 25, maxWidth: 25),

                    icon: SvgPicture.asset(
                      'assets/ficons/First Style 1.svg',
                      width: 25,
                    ),
                  ),
                ),
                SizedBox(width: 3),
                SizedBox(
                  width: 25,
                  height: 25,

                  child: IconButton(
                    padding: EdgeInsets.zero,

                    onPressed: () {},
                    icon: SvgPicture.asset(
                      "assets/ficons/Second Style 1.svg",
                      width: 18.26,
                      height: 18.3,
                    ),
                  ),
                ),
              ],
            ),
            // !\\\\\\\\\\\\\\\\\\\القسم الثاني\\\\\\\\\\\\\\\\\
            SizedBox(height: 10),

            FullScreenCards(),
            Container(
              width: 200,
              height: 200,
              color: Colors.amberAccent,
              child: Center(
                child: OverflowBox(
                  maxWidth: double.infinity,
                  child: Container(
                    // margin: EdgeInsets.all(10),
                    width: MediaQuery.of(context).size.width,
                    height: 100,
                    color: Colors.blueAccent,
                    child: Container(
                      margin: EdgeInsets.all(10),
                      color: Colors.amberAccent,
                      child: Center(child: Text("1")),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(),
    );
  }
}

AppBar _buildAppBar() {
  return AppBar(
    backgroundColor: Colors.transparent,
    leadingWidth: 100,
    leading: Row(
      children: [
        TextButton(
          onPressed: () {
            print("Exit");
          },
          style: TextButton.styleFrom(
            // alignment: Alignment.bottomCenter,
            textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            foregroundColor:
                AppColors.primaryTextColor, // Sets the ripple/splash color
            backgroundColor: Colors.transparent, // Background color
            padding: EdgeInsets.symmetric(horizontal: -2, vertical: -1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(
                Appicons.exit_1,
                color: AppColors.primaryTextColor,
                size: 19,
              ),
              SizedBox(width: 3.82),
              Text(
                "Exit",
                // style: TextStyle(color:  AppColors.iconsBlack),
              ),
            ],
          ),

          // Add the style property here
        ),
      ],
    ),
    actions: [
      IconButton(
        onPressed: () {},
        icon: SvgPicture.asset(
          "assets/ficons/Notefications 1.svg",
          colorFilter: ColorFilter.mode(
            AppColors.primaryTextColor,
            BlendMode.srcIn,
          ),
        ),
      ),
    ],
  );
}

class AccountDisplay extends StatelessWidget {
  const AccountDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 8),
      height: 120,
      decoration: BoxDecoration(
        gradient: AppColors.linearGradient,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              flex: 2,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      print("tap");
                    },
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: Center(
                        child: Icon(
                          Icons.remove_red_eye_outlined,
                          color: AppColors.accentMint,
                          size: 19.5,
                        ),
                      ),
                    ),
                  ),

                  Text(
                    "Save Account",
                    style: TextStyle(
                      color: AppColors.accentMint,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Opacity(opacity: 0, child: SizedBox(width: 20)),
                ],
              ),
            ),

            // SizedBox(height: 25),
            Expanded(
              flex: 3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "215-589-01",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        Text(
                          "Dollar..",
                          style: TextStyle(
                            color: AppColors.accentMint,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    flex: 0,
                    child: Padding(
                      padding: const EdgeInsetsGeometry.symmetric(
                        vertical: 2.0,
                      ),
                      child: Container(
                        // height: 27,
                        width: 1,
                        color: AppColors.accentMint,
                      ),
                    ),
                  ),
                  Expanded(
                    // flex: 3,
                    child: Center(
                      child: Text(
                        "352,721",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FullScreenCards extends StatefulWidget {
  const FullScreenCards({super.key});

  @override
  _FullScreenCardsState createState() => _FullScreenCardsState();
}

class _FullScreenCardsState extends State<FullScreenCards> {
  // استخدام viewportFraction هو الحل الرسمي والمستقر
  // 0.93 تعني أن البطاقة ستأخذ 93% من عرض الشاشة، والمساحة المتبقية ستكون للفراغات
  final PageController _controller = PageController(
    viewportFraction: 1,
    keepPage: true,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 120,

          child: OverflowBox(
            maxWidth: double.infinity,
            child: SizedBox(
              width: MediaQuery.of(context).size.width,

              child: PageView(
                physics: BouncingScrollPhysics(),
                // padEnds: false,
                // dragStartBehavior: DragStartBehavior.down,
                // allowImplicitScrolling: true,
                // clipBehavior: Clip.none,
                controller: _controller,
                scrollDirection: Axis.horizontal,
                children: [
                  // _aaa(
                  //   const Color.fromARGB(255, 0, 60, 255),
                  //   const Color.fromARGB(255, 255, 137, 137),
                  //   "1",
                  // ),
                  // _aaa(
                  //   const Color.fromARGB(255, 255, 0, 0),
                  //   const Color.fromARGB(255, 139, 255, 168),
                  //   "2",
                  // ),
                  // _aaa(
                  //   const Color.fromARGB(255, 0, 255, 55),
                  //   const Color.fromARGB(255, 142, 150, 255),
                  //   "3",
                  // ),
                  AccountDisplay(),
                  AccountDisplay(),
                  AccountDisplay(),
                  // _buildCard(Colors.teal, 'البطاقة الثانية'),
                  // _buildCard(Colors.indigo, 'البطاقة الثالثة'),
                ],
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SmoothPageIndicator(
            controller: _controller, // PageController
            count: 3,
            effect: WormEffect(
              dotHeight: 8,
              dotWidth: 8,
              dotColor: AppColors.inactiveDotColor,
              activeDotColor: AppColors.lightGreen,
            ), // your preferred effect
            onDotClicked: (index) {},
          ),
        ),
      ],
    );
  }

  // Widget _aaa(Color color, Color color2, String text) {
  //   return OverflowBox(
  //     maxWidth: double.infinity,
  //     child: Container(
  //       color: Colors.red,
  //       width: MediaQuery.of(context).size.width,

  //       // height: 80,
  //       // color: Colors.white,
  //       child: Container(
  //         // margin: EdgeInsets.only(left: 10, right: 10),
  //         child: Container(
  //           margin: EdgeInsets.all(10),
  //           color: Colors.amberAccent,
  //           child: Center(child: Text("1")),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildCard(Color color, String text) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //     child: Container(
  //       margin: EdgeInsets.symmetric(horizontal: 8),
  //       child: AccountDisplay(),
  //     ),
  //   );
  // }
}

class NavigationBar extends StatelessWidget {
  const NavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              // iconSize: 20,
              onPressed: () {},
              icon: SvgPicture.asset(
                "assets/ficons/Side Bar Menue 1.svg",
                width: 30,
                height: 22,
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  icon: SvgPicture.asset(
                    "assets/ficons/Home 1.svg",
                    width: 16.7,
                    height: 18.34,
                    colorFilter: ColorFilter.mode(
                      AppColors.lightGreen,
                      BlendMode.srcIn,
                    ),
                  ),
                  onPressed: () {},
                  // icon: Icon(Appicons.home_1, color: AppColors.lightGreen),
                ),

                // SizedBox(height: 11.2),
                Container(
                  width: 35,
                  height: 2.5,

                  decoration: BoxDecoration(
                    color: AppColors.lightGreen,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                "assets/ficons/QR COde 1.svg",
                colorFilter: ColorFilter.mode(
                  AppColors.primaryTextColor,
                  BlendMode.srcIn,
                ),
                width: 28.09,
                height: 28.09,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class ButtonShowcase extends StatelessWidget {
//   const ButtonShowcase({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final brightness = MediaQuery.platformBrightnessOf(context);

//     return Theme(
//       data: ThemeData(brightness: brightness),
//       child: Column(
//         children: [
//           Text("brightness$brightness"),
//           FilledButton(onPressed: () {}, child: Text("data")),
//           CupertinoButton.filled(child: Text("data"), onPressed: () {}),
//         ],
//       ),
//     );
//   }
// }

// @Preview(
//   group: 'Brightness',
//   name: 'Example - light',
//   brightness: Brightness.light,
// )
// @Preview(
//   group: 'Brightness',
//   name: 'Example - dark',
//   brightness: Brightness.dark,
// )
// Widget buttonPreview() => const ButtonShowcase();
// / Creates light and dark mode previews.
// final class MultiBrightnessPreview extends MultiPreview {
//   const MultiBrightnessPreview();

//   @override
//   List<Preview> get previews => const [
//     Preview(
//       group: 'Brightness',
//       name: 'Example - light',
//       brightness: Brightness.light,
//     ),
//     Preview(
//       group: 'Brightness',
//       name: 'Example - dark',
//       brightness: Brightness.dark,
//     ),
//   ];
// }

// @MultiBrightnessPreview()
// Widget buttonPreview() => const ButtonShowcase();
