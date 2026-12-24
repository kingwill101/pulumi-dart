// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Capacity rule.
class const ResourceTypeRegistrationPropertiesCapacityRuleResponse({
  /// Capacity policy.
  final pulumi.Input<String?>? capacityPolicy,

  /// Sku alias
  final pulumi.Input<String?>? skuAlias,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityPolicy': ?capacityPolicy,
      'skuAlias': ?skuAlias,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityPolicy: pulumi.decodeOptionalInput(
        map['capacityPolicy'],
        pulumi.decodeString,
      ),
      skuAlias: pulumi.decodeOptionalInput(
        map['skuAlias'],
        pulumi.decodeString,
      ),
    );
  }
}
