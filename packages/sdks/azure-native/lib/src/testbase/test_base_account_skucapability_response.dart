// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the Test Base Account SKU Capability.
class const TestBaseAccountSKUCapabilityResponse({
  /// An invariant to describe the feature, such as 'SLA'.
  required final pulumi.Input<String> name,

  /// An invariant if the feature is measured by quantity, such as 99.9%.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
