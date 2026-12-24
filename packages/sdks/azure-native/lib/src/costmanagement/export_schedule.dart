// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_recurrence_period.dart';

/// The schedule associated with the export.
class const ExportSchedule({
  /// The schedule recurrence.
  final pulumi.Input<dynamic>? recurrence,

  /// Has start and end date of the recurrence. The start date must be in future. If present, the end date must be greater than start date.
  final pulumi.Input<ExportRecurrencePeriod?>? recurrencePeriod,

  /// The status of the export's schedule. If 'Inactive', the export's schedule is paused.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrence': ?recurrence,
      'recurrencePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            ExportRecurrencePeriod,
            Map<String, dynamic>
          >(recurrencePeriod, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrence: pulumi.decodeOptionalInput(
        map['recurrence'],
        (value) => value,
      ),
      recurrencePeriod: pulumi.decodeOptionalObjectInput(
        map['recurrencePeriod'],
        ExportRecurrencePeriod.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
