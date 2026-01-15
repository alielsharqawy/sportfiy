import 'package:flutter/material.dart';

/// Helper class to determine qualification zones and colors for different leagues
class QualificationZonesHelper {
  /// Gets the border color for a team position based on league code
  static Color? getBorderColor(String leagueCode, int position, int totalTeams) {
    final zones = _getZones(leagueCode, totalTeams);
    
    for (final zone in zones) {
      if (position >= zone.startPosition && position <= zone.endPosition) {
        return zone.color;
      }
    }
    
    return null; // No special color
  }

  /// Gets zone information for legend display
  static List<ZoneInfo> getLeagueZones(String leagueCode, int totalTeams) {
    return _getZones(leagueCode, totalTeams);
  }

  static List<ZoneInfo> _getZones(String leagueCode, int totalTeams) {
    switch (leagueCode.toUpperCase()) {
      // Premier League
      case 'PL':
        return [
          ZoneInfo(1, 4, Colors.blue[700]!, 'Champions League'),
          ZoneInfo(5, 5, Colors.orange[700]!, 'Europa League'),
          ZoneInfo(6, 6, Colors.green[700]!, 'Conference League'),
          if (totalTeams >= 18) ZoneInfo(totalTeams - 2, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      // La Liga
      case 'PD':
        return [
          ZoneInfo(1, 4, Colors.blue[700]!, 'Champions League'),
          ZoneInfo(5, 5, Colors.orange[700]!, 'Europa League'),
          ZoneInfo(6, 6, Colors.green[700]!, 'Conference League'),
          if (totalTeams >= 18) ZoneInfo(totalTeams - 2, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      // Serie A
      case 'SA':
        return [
          ZoneInfo(1, 4, Colors.blue[700]!, 'Champions League'),
          ZoneInfo(5, 5, Colors.orange[700]!, 'Europa League'),
          ZoneInfo(6, 6, Colors.green[700]!, 'Conference League'),
          if (totalTeams >= 18) ZoneInfo(totalTeams - 2, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      // Bundesliga
      case 'BL1':
        return [
          ZoneInfo(1, 4, Colors.blue[700]!, 'Champions League'),
          ZoneInfo(5, 5, Colors.orange[700]!, 'Europa League'),
          ZoneInfo(6, 6, Colors.green[700]!, 'Conference League'),
          if (totalTeams >= 16) ZoneInfo(16, 16, Colors.orange[300]!, 'Relegation Playoff'),
          if (totalTeams >= 17) ZoneInfo(totalTeams - 1, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      // Ligue 1
      case 'FL1':
        return [
          ZoneInfo(1, 3, Colors.blue[700]!, 'Champions League'),
          ZoneInfo(4, 4, Colors.orange[700]!, 'Europa League'),
          ZoneInfo(5, 5, Colors.green[700]!, 'Conference League'),
          if (totalTeams >= 16) ZoneInfo(16, 16, Colors.orange[300]!, 'Relegation Playoff'),
          if (totalTeams >= 17) ZoneInfo(totalTeams - 1, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      // Champions League
      case 'CL':
        return [
          ZoneInfo(1, 8, Colors.green[700]!, 'Round of 16'),
          ZoneInfo(9, 24, Colors.orange[600]!, 'Playoff Round'),
          if (totalTeams > 24) ZoneInfo(25, totalTeams, Colors.red[700]!, 'Eliminated'),
        ];

      // Europa League
      case 'EL':
        return [
          ZoneInfo(1, 8, Colors.green[700]!, 'Round of 16'),
          ZoneInfo(9, 24, Colors.orange[600]!, 'Playoff Round'),
          if (totalTeams > 24) ZoneInfo(25, totalTeams, Colors.red[700]!, 'Eliminated'),
        ];

      // World Cup
      case 'WC':
        if (totalTeams <= 8) {
          return [
            ZoneInfo(1, 2, Colors.green[700]!, 'Qualified'),
            if (totalTeams >= 3) ZoneInfo(3, totalTeams, Colors.grey[400]!, 'Not Qualified'),
          ];
        }
        return [];

      // European Championship
      case 'EC':
        if (totalTeams <= 8) {
          return [
            ZoneInfo(1, 2, Colors.green[700]!, 'Qualified'),
            if (totalTeams >= 3) ZoneInfo(3, 3, Colors.orange[600]!, 'Best 3rd Place'),
            if (totalTeams >= 4) ZoneInfo(4, totalTeams, Colors.grey[400]!, 'Not Qualified'),
          ];
        }
        return [];

      // Eredivisie
      case 'DED':
        return [
          ZoneInfo(1, 1, Colors.blue[700]!, 'Champions League'),
          ZoneInfo(2, 2, Colors.blue[400]!, 'Champions League Qual.'),
          ZoneInfo(3, 4, Colors.orange[700]!, 'Europa/Conference League'),
          if (totalTeams >= 16) ZoneInfo(16, 16, Colors.orange[300]!, 'Relegation Playoff'),
          if (totalTeams >= 17) ZoneInfo(totalTeams - 1, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      // Campeonato Brasileiro Série A
      case 'BSA':
        return [
          ZoneInfo(1, 4, Colors.blue[700]!, 'Copa Libertadores'),
          ZoneInfo(5, 6, Colors.orange[700]!, 'Copa Libertadores Qual.'),
          ZoneInfo(7, 12, Colors.green[700]!, 'Copa Sudamericana'),
          if (totalTeams >= 17) ZoneInfo(totalTeams - 3, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      // Primeira Liga
      case 'PPL':
        return [
          ZoneInfo(1, 2, Colors.blue[700]!, 'Champions League'),
          ZoneInfo(3, 3, Colors.orange[700]!, 'Europa League'),
          ZoneInfo(4, 4, Colors.green[700]!, 'Conference League'),
          if (totalTeams >= 16) ZoneInfo(16, 16, Colors.orange[300]!, 'Relegation Playoff'),
          if (totalTeams >= 17) ZoneInfo(totalTeams - 1, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      // Championship
      case 'ELC':
        return [
          ZoneInfo(1, 2, Colors.green[700]!, 'Promotion'),
          ZoneInfo(3, 6, Colors.orange[600]!, 'Playoff'),
          if (totalTeams >= 21) ZoneInfo(totalTeams - 2, totalTeams, Colors.red[700]!, 'Relegation'),
        ];

      default:
        // Default for unknown leagues - just highlight top 3
        return [
          ZoneInfo(1, 1, Colors.amber[700]!, 'Champion'),
          ZoneInfo(2, 3, Colors.grey[600]!, 'Top 3'),
        ];
    }
  }
}

/// Information about a qualification/relegation zone
class ZoneInfo {
  final int startPosition;
  final int endPosition;
  final Color color;
  final String description;

  ZoneInfo(this.startPosition, this.endPosition, this.color, this.description);

  bool containsPosition(int position) {
    return position >= startPosition && position <= endPosition;
  }
}

