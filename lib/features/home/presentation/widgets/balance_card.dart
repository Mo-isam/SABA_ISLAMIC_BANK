import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'account_Info_widget.dart';
import 'dart:math';

class AccountsCardList extends StatefulWidget {
  const AccountsCardList({super.key});

  @override
  State<AccountsCardList> createState() => _AccountsCardListState();
}

class _AccountsCardListState extends State<AccountsCardList> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.7, initialPage: 1);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final List<Widget> cards = const [
      AccountInfoWidget(),
      AccountInfoWidget(),
      AccountInfoWidget(),
      AccountInfoWidget(),
      AccountInfoWidget(),
    ];

    return Column(
      children: [
        SizedBox(
          height: 130,
          child: PageView.builder(
            clipBehavior: Clip.none,
            physics: const BouncingScrollPhysics(),
            controller: _pageController,
            itemCount: cards.length,
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double pageValue = _pageController.initialPage.toDouble();

                  if (_pageController.hasClients &&
                      _pageController.position.haveDimensions) {
                    pageValue = _pageController.page ?? pageValue;
                  }

                  // الحسابات الرياضية للمسافة والتكبير
                  final double position = index - pageValue;
                  final double absPosition = position.abs();
                  final double dynamicScaleFactor =
                      ((screenWidth / 1000) + 0.07).clamp(0.2, 0.9);
                  final double scale = 1.0 + (absPosition * dynamicScaleFactor);

                  // الحسابات الهندسية للزوايا والأبعاد
                  const double curveFactor = 0.55;
                  final double angle = position * curveFactor;
                  const double radius = 120.0;
                  final double offsetZ = absPosition * radius;
                  final double offsetX = position * 10.0;

                  // تطبيق المصفوفة
                  final Matrix4 transformMatrix = Matrix4.identity()
                    ..setEntry(3, 2, 0.002)
                    ..translate(offsetX, 0.0, offsetZ)
                    ..rotateY(isRtl ? -angle : angle)
                    ..scale(scale);

                  return Transform(
                    alignment: Alignment.center,
                    transform: transformMatrix,
                    child: child,
                  );
                },
                child: cards[index], // تمت إزالة Padding الصفري لأنه غير ضروري
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 13.0),
          child: SmoothPageIndicator(
            controller: _pageController,
            count: cards.length,
            effect: WormEffect(
              dotHeight: 8,
              dotWidth: 8,
              dotColor: AppColors.inactiveDotColor,
              activeDotColor: AppColors.lightGreen,
            ),
          ),
        ),
      ],
    );
  }
}
