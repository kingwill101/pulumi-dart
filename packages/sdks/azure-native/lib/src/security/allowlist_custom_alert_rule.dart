// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A custom alert rule that checks if a value (depends on the custom alert type) is allowed.
class const AllowlistCustomAlertRule({
  /// The values to allow. The format of the values depends on the rule type.
  required final pulumi.Input<List<String>> allowlistValues,

  /// Status of the custom alert.
  required final pulumi.Input<bool> isEnabled,

  /// The type of the custom alert rule.
  /// Expected value is 'AllowlistCustomAlertRule'.
  required final pulumi.Input<String> ruleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlistValues': allowlistValues,
      'isEnabled': isEnabled,
      'ruleType': ruleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlistValues: pulumi.decodeInput(
        map['allowlistValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
    );
  }
}
