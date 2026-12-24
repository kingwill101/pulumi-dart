// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentOutputContext({
  /// Name of the output context.
  required final pulumi.Input<String> name,

  /// Amount of time, in seconds, that the output context should remain active. The time is figured from the first time the context is sent to the user.
  required final pulumi.Input<int> timeToLiveInSeconds,

  /// Number of conversation turns that the output context should remain active. The number of turns is counted from the first time that the context is sent to the user.
  required final pulumi.Input<int> turnsToLive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'timeToLiveInSeconds': timeToLiveInSeconds,
      'turnsToLive': turnsToLive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      timeToLiveInSeconds: pulumi.decodeInput(
        map['timeToLiveInSeconds'],
        pulumi.decodeInt,
      ),
      turnsToLive: pulumi.decodeInput(map['turnsToLive'], pulumi.decodeInt),
    );
  }
}
