class AppConstants {
  static const appName = 'AI Explorer';
  static const groqApiKey = String.fromEnvironment('GROQ_API_KEY', defaultValue: '');
  static const newsApiKey = String.fromEnvironment('NEWS_API_KEY', defaultValue: '');
}

