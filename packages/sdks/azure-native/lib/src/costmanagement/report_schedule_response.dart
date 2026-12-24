// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_recurrence_period_response.dart';

/// The schedule associated with a report.
class const ReportScheduleResponse({
  /// The schedule recurrence.
  required final pulumi.Input<String> recurrence,

  /// Has start and end date of the recurrence. The start date must be in future. If present, the end date must be greater than start date.
  final pulumi.Input<ReportRecurrencePeriodResponse?>? recurrencePeriod,

  /// The status of the schedule. Whether active or not. If inactive, the report's scheduled execution is paused.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrence': recurrence,
      'recurrencePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            ReportRecurrencePeriodResponse,
            Map<String, dynamic>
          >(recurrencePeriod, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrence: pulumi.decodeInput(map['recurrence'], pulumi.decodeString),
      recurrencePeriod: pulumi.decodeOptionalObjectInput(
        map['recurrencePeriod'],
        ReportRecurrencePeriodResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
