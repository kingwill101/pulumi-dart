// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig({
  /// If enabled, traffic matching each unique value for the specified type constitutes a separate traffic unit. It can only be set to true if value is empty.
  required final pulumi.Input<bool> enableEachUniqueValue,

  /// Type of this configuration.
  required final pulumi.Input<String> type,

  /// Requests that match this value constitute a granular traffic unit.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableEachUniqueValue': enableEachUniqueValue,
      'type': type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableEachUniqueValue: pulumi.decodeInput(
        map['enableEachUniqueValue'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
