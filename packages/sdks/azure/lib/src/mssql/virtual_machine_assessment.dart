// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_assessment_schedule.dart';

class const VirtualMachineAssessment({
  /// Should Assessment be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Should Assessment be run immediately? Defaults to `false`.
  final pulumi.Input<bool?>? runImmediately,

  /// An `schedule` block as defined below.
  final pulumi.Input<VirtualMachineAssessmentSchedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'runImmediately': ?runImmediately,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineAssessmentSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      runImmediately: pulumi.decodeOptionalInput(
        map['runImmediately'],
        pulumi.decodeBool,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        VirtualMachineAssessmentSchedule.fromMap,
      ),
    );
  }
}
