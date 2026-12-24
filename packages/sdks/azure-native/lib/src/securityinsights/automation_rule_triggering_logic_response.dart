// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes automation rule triggering logic.
class const AutomationRuleTriggeringLogicResponse({
  /// The conditions to evaluate to determine if the automation rule should be triggered on a given object.
  final pulumi.Input<List<dynamic>?>? conditions,

  /// Determines when the automation rule should automatically expire and be disabled.
  final pulumi.Input<String?>? expirationTimeUtc,

  /// Determines whether the automation rule is enabled or disabled.
  required final pulumi.Input<bool> isEnabled,
  required final pulumi.Input<String> triggersOn,
  required final pulumi.Input<String> triggersWhen,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions': ?conditions,
      'expirationTimeUtc': ?expirationTimeUtc,
      'isEnabled': isEnabled,
      'triggersOn': triggersOn,
      'triggersWhen': triggersWhen,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      expirationTimeUtc: pulumi.decodeOptionalInput(
        map['expirationTimeUtc'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      triggersOn: pulumi.decodeInput(map['triggersOn'], pulumi.decodeString),
      triggersWhen: pulumi.decodeInput(
        map['triggersWhen'],
        pulumi.decodeString,
      ),
    );
  }
}
