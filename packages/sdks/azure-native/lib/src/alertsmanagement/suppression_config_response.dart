// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'suppression_schedule_response.dart';

/// Suppression logic for a given action rule
class const SuppressionConfigResponse({
  /// Specifies when the suppression should be applied
  required final pulumi.Input<String> recurrenceType,

  /// suppression schedule configuration
  final pulumi.Input<SuppressionScheduleResponse?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrenceType': recurrenceType,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            SuppressionScheduleResponse,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrenceType: pulumi.decodeInput(
        map['recurrenceType'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        SuppressionScheduleResponse.fromMap,
      ),
    );
  }
}
