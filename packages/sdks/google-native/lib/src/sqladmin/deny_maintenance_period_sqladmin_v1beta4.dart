// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deny Maintenance Periods. This specifies a date range during when all CSA rollout will be denied.
class const DenyMaintenancePeriodSqladminV1beta4({
  /// "deny maintenance period" end date. If the year of the end date is empty, the year of the start date also must be empty. In this case, it means the deny maintenance period recurs every year. The date is in format yyyy-mm-dd i.e., 2020-11-01, or mm-dd, i.e., 11-01
  final pulumi.Input<String?>? endDate,

  /// "deny maintenance period" start date. If the year of the start date is empty, the year of the end date also must be empty. In this case, it means the deny maintenance period recurs every year. The date is in format yyyy-mm-dd i.e., 2020-11-01, or mm-dd, i.e., 11-01
  final pulumi.Input<String?>? startDate,

  /// Time in UTC when the "deny maintenance period" starts on start_date and ends on end_date. The time is in format: HH:mm:SS, i.e., 00:00:00
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate': ?endDate,
      'startDate': ?startDate,
      'time': ?time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
