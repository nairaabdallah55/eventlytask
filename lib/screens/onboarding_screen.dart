import 'package:flutter/material.dart';
import '../models/onboarding_model.dart';
import '../widgets/onboarding_appbar.dart';
import '../widgets/onboarding_pageview.dart';
import '../widgets/onboarding_dots.dart';
import '../widgets/onboarding_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  final List<OnboardingModel> onboardingData = [
    OnboardingModel(
      image: 'assets/images/on1.png',
      title: 'Find Events That Inspire You',
      description: 'Dive into a world of events crafted to fit your unique interests. Whether you re into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of avery opportunity around you..',
    ),
    OnboardingModel(
      image: 'assets/images/on2.png',
      title: 'Effortless Event Planning',
      description: 'Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating detalis, we have got you covered. Plan with ease and focus on what matters - creating an unforgettable experience for you and your guests.',
    ),
    OnboardingModel(
      image: 'assets/images/on3.png',
      title: 'Connect with Friends',
      description: 'Make every event memorable by sharing the experience with others, Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: OnboardingAppBar(),
      body: Column(
        children: [
          OnboardingPageView(
            controller: controller,
            data: onboardingData,
            currentIndex: currentIndex,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          OnboardingButton(
            controller: controller,
            currentIndex: currentIndex,
            length: onboardingData.length,
          ),
        ],
      ),
    );
  }
}