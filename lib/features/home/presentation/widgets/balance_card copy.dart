import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'account_Info_widget.dart';

class AccountsCardList extends StatefulWidget {
  const AccountsCardList({super.key});

  @override
  State<AccountsCardList> createState() => _AccountsCardListState();
}

class _AccountsCardListState extends State<AccountsCardList> {
  final PageController _controller = PageController(
    viewportFraction: 0.7,
    keepPage: true,
    initialPage: 1,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> cards = [
      const AccountInfoWidget(),
      const AccountInfoWidget(),
      const AccountInfoWidget(),
    ];
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: OverflowBox(
            maxWidth: double.infinity,
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: PageView(
                physics: BouncingScrollPhysics(),

                controller: _controller,
                scrollDirection: Axis.horizontal,
                children: cards,
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 13.0),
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
}
