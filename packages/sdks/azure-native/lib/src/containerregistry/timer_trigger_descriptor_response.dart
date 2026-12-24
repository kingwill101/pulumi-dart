// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TimerTriggerDescriptorResponse({
  /// The occurrence that triggered the run.
  final pulumi.Input<String?>? scheduleOccurrence,

  /// The timer trigger name that caused the run.
  final pulumi.Input<String?>? timerTriggerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduleOccurrence': ?scheduleOccurrence,
      'timerTriggerName': ?timerTriggerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduleOccurrence: pulumi.decodeOptionalInput(
        map['scheduleOccurrence'],
        pulumi.decodeString,
      ),
      timerTriggerName: pulumi.decodeOptionalInput(
        map['timerTriggerName'],
        pulumi.decodeString,
      ),
    );
  }
}
