// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustRiskBehaviorBehaviors({
  /// Explains what the behavior detects.
  required final pulumi.Input<String> description,

  /// Whether the behavior counts toward the risk score.
  required final pulumi.Input<bool> enabled,

  /// Display name of the behavior.
  required final pulumi.Input<String> name,

  /// Risk score points of a behavior.
  required final pulumi.Input<int> points,

  /// Risk level of a behavior or an event.
  /// Available values: "info", "low", "medium", "high".
  required final pulumi.Input<String> riskLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'enabled': enabled,
      'name': name,
      'points': points,
      'riskLevel': riskLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      points: pulumi.decodeInput(map['points'], pulumi.decodeInt),
      riskLevel: pulumi.decodeInput(map['riskLevel'], pulumi.decodeString),
    );
  }
}
