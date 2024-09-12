class LanguageModels {
  final String title;
  final String image;
  final String langCode;

  const LanguageModels({
    required this.image,
    required this.langCode,
    required this.title,
  });

  @override
  List<Object> get props => [
        title,
        image,
        langCode,
      ];

  static List<LanguageModels> listLanguage() {
    return [
      const LanguageModels(
          image: 'assets/flags/us-flag.png', langCode: 'EN', title: 'English'),
      const LanguageModels(
          image: 'assets/flags/idn-flag.png',
          langCode: 'ID',
          title: 'Indonesia'),
    ];
  }
}
