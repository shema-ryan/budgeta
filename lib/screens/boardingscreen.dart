import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../controllers/sharedcontroller.dart';
import '../models/errormodel.dart';
import '../widgets/widget.dart';

class BoardingScreen extends StatefulWidget {
  const BoardingScreen({super.key});

  @override
  State<BoardingScreen> createState() => _BoardingScreenState();
}

class _BoardingScreenState extends State<BoardingScreen> {
  late final PageController pageController;
  int selected = 0;
  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final appHeight = constraints.maxHeight;
          final appWidth = constraints.maxWidth;
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: appWidth * 0.05,
              vertical: 0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 9,
                  child: PageView(
                    controller: PageController(),
                    onPageChanged: (value) {
                      setState(() {
                        selected = value;
                      });
                    },
                    children: [
                      PageViewCard(
                        header: 'Track Your Spending Effortlessly',
                        footer:
                            'Keep an eye on every expense in real time. Budgeta helps you understand where your money goes , so you stay in connection',
                        imageUrl: 'assets/images/first.svg',
                      ),
                      PageViewCard(
                        header: 'Save Smarter, Reach Goals Faster',
                        footer:
                            'Set saving goals and let Budgeta guide your progress. Watch your savings grow with every smart choice you make.',
                        imageUrl: 'assets/images/second.svg',
                      ),
                      PageViewCard(
                        header: 'Make Every Shilling Count',
                        footer:
                            'Get Insights, tips, and reminders to help you budget better , Every transaction bring you closer to financial peace of mind.',
                        imageUrl: 'assets/images/third.svg',
                      ),
                    ],
                  ),
                ),
                selected == 2
                    ? ElevatedButton(
                        onPressed: () async {
                          try {
                            await insertOnBoardingState(
                              value: ('viewOnBoarding', true),
                            );
                            if (context.mounted) {
                              GoRouter.of(context).go('/signUp');
                            }
                          } catch (error) {
                            showError(error as Exception);
                          }
                        },
                        child: const AutoSizeText('Let\'s get Started '),
                      )
                    : SizedBox(
                        height: appHeight * 0.005,
                        child: ListView.builder(
                          shrinkWrap: true,
                    
                          scrollDirection: Axis.horizontal,
                          itemCount: 3,
                          itemBuilder: (context, index) => AnimatedContainer(
                            duration: const Duration(microseconds: 100),
                            curve: Curves.elasticInOut,
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            constraints: BoxConstraints(
                              maxWidth: selected == index
                                  ? appWidth * 0.08
                                  : appWidth * 0.05,
                            ),
                            decoration: BoxDecoration(
                              color: selected == index
                                  ? Theme.of(context).primaryColor
                                  : Colors.grey,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      const Spacer()
              ],
            ),
          );
        },
      ),
    );
  }
}
