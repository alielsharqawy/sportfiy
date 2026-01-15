class RouteNames {
  static const String home = '/home';
  static const String matches = '/matches/:category';
  static const String matchDetail = '/match/:category/:id';
  static const String leagues = '/leagues';
  static const String leagueTable = '/league/:leagueId';

  // Helper method to generate match route
  static String getMatchRoute(String category) => '/matches/$category';

  // Helper method to generate match detail route
  static String getMatchDetailRoute(String category, String id) =>
      '/match/$category/$id';

  // Helper method to generate league table route
  static String getLeagueTableRoute(String leagueId) => '/league/$leagueId';
}
