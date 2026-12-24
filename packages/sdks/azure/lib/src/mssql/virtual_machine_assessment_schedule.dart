// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineAssessmentSchedule({
  /// What day of the week the assessment will be run. Possible values are `Friday`, `Monday`, `Saturday`, `Sunday`, `Thursday`, `Tuesday` and `Wednesday`.
  required final pulumi.Input<String> dayOfWeek,

  /// How many months between assessment runs. Valid values are between `1` and `5`.
  ///
  /// &gt; **Note:** Either one of `weeklyInterval` or `monthlyOccurrence` must be specified.
  final pulumi.Input<int?>? monthlyOccurrence,

  /// What time the assessment will be run. Must be in the format `HH:mm`.
  required final pulumi.Input<String> startTime,

  /// How many weeks between assessment runs. Valid values are between `1` and `6`.
  final pulumi.Input<int?>? weeklyInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'monthlyOccurrence': ?monthlyOccurrence,
      'startTime': startTime,
      'weeklyInterval': ?weeklyInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      monthlyOccurrence: pulumi.decodeOptionalInput(
        map['monthlyOccurrence'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      weeklyInterval: pulumi.decodeOptionalInput(
        map['weeklyInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
