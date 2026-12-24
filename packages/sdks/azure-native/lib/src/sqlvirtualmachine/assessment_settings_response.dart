// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_response.dart';

/// Configure SQL best practices Assessment for databases in your SQL virtual machine.
class const AssessmentSettingsResponse({
  /// Enable or disable SQL best practices Assessment feature on SQL virtual machine.
  final pulumi.Input<bool?>? enable,

  /// Run SQL best practices Assessment immediately on SQL virtual machine.
  final pulumi.Input<bool?>? runImmediately,

  /// Schedule for SQL best practices Assessment.
  final pulumi.Input<ScheduleResponse?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': ?enable,
      'runImmediately': ?runImmediately,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleResponse,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      runImmediately: pulumi.decodeOptionalInput(
        map['runImmediately'],
        pulumi.decodeBool,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ScheduleResponse.fromMap,
      ),
    );
  }
}
