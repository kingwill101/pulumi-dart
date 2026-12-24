// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayRuleActionRouteToTargetWeightedRouteTrafficSplit({
  /// Description of the rule. Between 1 and 256 characters.
  final pulumi.Input<String?>? description,

  /// Up to 25 key/value metadata pairs describing this variant.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Name of this variant. Between 1 and 64 characters; alphanumeric with internal hyphens.
  required final pulumi.Input<String> name,

  /// Name of the gateway target this variant points to.
  required final pulumi.Input<String> targetName,

  /// Percentage of traffic routed to this variant, between 1 and 99.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'metadata': ?metadata,
      'name': name,
      'targetName': targetName,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
