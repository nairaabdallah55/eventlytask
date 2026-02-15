import 'package:flutter/material.dart';
import '../models/onboarding_model.dart';
import 'onboarding_item.dart';
import 'onboarding_dots.dart';

class OnboardingPageView extends StatelessWidget {
  final PageController controller;
  final List<OnboardingModel> data;
  final Function(int) onPageChanged;
  final int currentIndex;

  const OnboardingPageView({
    super.key,
    required this.controller,
    required this.data,
    required this.onPageChanged,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        controller: controller,
        itemCount: data.length,
        onPageChanged: onPageChanged,
        itemBuilder: (context, index) {
          return OnboardingItem(
            model: data[index],
            dots: OnboardingDots(
              length: data.length,
              currentIndex: currentIndex,
            ),
          );
        },
      ),
    );
  }
}