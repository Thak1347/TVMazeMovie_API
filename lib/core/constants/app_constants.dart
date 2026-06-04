class AppConstants {
  static const String appName = 'Movie App';
  static const int itemsPerPage = 20;
  static const int maxPages = 50;

  // Animation Durations
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration pageTransitionDuration = Duration(milliseconds: 400);
}

class ApiConstants {
  static const String baseUrl = 'https://api.tvmaze.com';
  static const String showsEndpoint = '/shows';
  static const String searchEndpoint = '/search/shows';
  static const String episodesEndpoint = '/episodes';
  static const String castEndpoint = '/cast';

  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
}
