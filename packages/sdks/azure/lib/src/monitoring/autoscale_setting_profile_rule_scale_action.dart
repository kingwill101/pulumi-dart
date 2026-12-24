// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoscaleSettingProfileRuleScaleAction({
  /// The amount of time to wait since the last scaling action before this action occurs. Must be between 1 minute and 1 week and formatted as a ISO 8601 string.
  required final pulumi.Input<String> cooldown,

  /// The scale direction. Possible values are `Increase` and `Decrease`.
  required final pulumi.Input<String> direction,

  /// The type of action that should occur. Possible values are `ChangeCount`, `ExactCount`, `PercentChangeCount` and `ServiceAllowedNextValue`.
  required final pulumi.Input<String> type,

  /// The number of instances involved in the scaling action.
  required final pulumi.Input<int> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cooldown': cooldown,
      'direction': direction,
      'type': type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cooldown: pulumi.decodeInput(map['cooldown'], pulumi.decodeString),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeInt),
    );
  }
}
