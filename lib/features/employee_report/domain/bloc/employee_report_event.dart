part of 'employee_report_bloc.dart';

sealed class EmployeeReportEvent extends Equatable {
  const EmployeeReportEvent();

  @override
  List<Object> get props => [];
}

class EmployeeChanged extends EmployeeReportEvent {
  const EmployeeChanged({required this.employeeId});
  final String employeeId;
}

class EmployeeMonthChanged extends EmployeeReportEvent {
  const EmployeeMonthChanged({required this.month});
  final int month;
}

class EmployeeYearChanged extends EmployeeReportEvent {
  const EmployeeYearChanged({required this.year});
  final String year;
}

class ReportPeriodChanged extends EmployeeReportEvent {
  const ReportPeriodChanged({required this.period});
  final ReportPeriod period;
}

class ReportDayChanged extends EmployeeReportEvent {
  const ReportDayChanged({required this.day});
  final DateTime day;
}

final class EmployeeReportFetchRequested extends EmployeeReportEvent {}

final class LoadEmployeeSlotsHistory extends EmployeeReportEvent {
  const LoadEmployeeSlotsHistory({this.isInitial = true});
  final bool isInitial;
}
