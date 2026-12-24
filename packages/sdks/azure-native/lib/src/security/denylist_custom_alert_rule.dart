// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A custom alert rule that checks if a value (depends on the custom alert type) is denied.
class const DenylistCustomAlertRule({
  /// The values to deny. The format of the values depends on the rule type.
  required final pulumi.Input<List<String>> denylistValues,

  /// Status of the custom alert.
  required final pulumi.Input<bool> isEnabled,

  /// The type of the custom alert rule.
  /// Expected value is 'DenylistCustomAlertRule'.
  required final pulumi.Input<String> ruleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'denylistValues': denylistValues,
      'isEnabled': isEnabled,
      'ruleType': ruleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      denylistValues: pulumi.decodeInput(
        map['denylistValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
    );
  }
}
