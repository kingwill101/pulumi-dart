// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_recurrence_period_response.dart';

/// The schedule associated with the export.
class const ExportScheduleResponse({
  /// The schedule recurrence.
  final pulumi.Input<String?>? recurrence,

  /// Has start and end date of the recurrence. The start date must be in future. If present, the end date must be greater than start date.
  final pulumi.Input<ExportRecurrencePeriodResponse?>? recurrencePeriod,

  /// The status of the export's schedule. If 'Inactive', the export's schedule is paused.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrence': ?recurrence,
      'recurrencePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            ExportRecurrencePeriodResponse,
            Map<String, dynamic>
          >(recurrencePeriod, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrence: pulumi.decodeOptionalInput(
        map['recurrence'],
        pulumi.decodeString,
      ),
      recurrencePeriod: pulumi.decodeOptionalObjectInput(
        map['recurrencePeriod'],
        ExportRecurrencePeriodResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
