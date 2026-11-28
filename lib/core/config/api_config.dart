abstract final class ApiConfig {
  /// Apne GitHub username se badal dein (neeche README mein steps hain).
  /// Jab tak yeh link kaam na kare, app khud bundled data (assets/data/pbs_latest.json) dikhati hai.
  static const String latestPricesUrl =
      'https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/mehngai-data/main/pbs_latest.json';

  static const Duration timeout = Duration(seconds: 8);
}
