class OnboardingData {
  String image;
  String title;
  String desc;

  OnboardingData({
    required this.title,
    required this.desc,
    required this.image,
  });

  static List<OnboardingData> onboardingPages = [
    OnboardingData(
      title: 'Unlimited movies, TV shows & more',
      desc: 'Watch anywhere. Cancel anytime.',
      image: 'images/pic.png',
    ),
    OnboardingData(
      title: 'There  is a plan for every fan',
      desc: 'Find the perfect plan that fits your style and passion.',
      image: 'images/pic1.png',
    ),
    OnboardingData(
      title: 'Cancel online anytime',
      desc: 'Join today, no reason to wait',
      image: 'images/pic2.png',
    ),
  ];
}
