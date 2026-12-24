// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlarmMuteRuleMuteTargets({
  /// List of alarm names to mute.
  required final pulumi.Input<List<String>> alarmNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alarmNames': alarmNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmNames: pulumi.decodeInput(
        map['alarmNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
