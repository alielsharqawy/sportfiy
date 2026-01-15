import 'package:score/feature/league/data/models/table_response_model.dart';

abstract class LeagueTableState {}

class LeagueTableInitial extends LeagueTableState {}

class LeagueTableLoading extends LeagueTableState {}

class LeagueTableLoaded extends LeagueTableState {
  final TableResponseModel tableData;

  LeagueTableLoaded(this.tableData);
}

class LeagueTableError extends LeagueTableState {
  final String message;

  LeagueTableError(this.message);
}

