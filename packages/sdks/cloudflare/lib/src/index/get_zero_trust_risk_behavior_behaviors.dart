// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetZeroTrustRiskBehaviorBehaviors {
  /// Explains what the behavior detects.
  final pulumi.Input<String> description;
  /// Whether the behavior counts toward the risk score.
  final pulumi.Input<bool> enabled;
  /// Display name of the behavior.
  final pulumi.Input<String> name;
  /// Risk score points of a behavior.
  final pulumi.Input<int> points;
  /// Risk level of a behavior or an event.
  /// Available values: "info", "low", "medium", "high".
  final pulumi.Input<String> riskLevel;

  /// Creates a new [GetZeroTrustRiskBehaviorBehaviors].
  /// [description] Explains what the behavior detects.
  /// [enabled] Whether the behavior counts toward the risk score.
  /// [name] Display name of the behavior.
  /// [points] Risk score points of a behavior.
  /// [riskLevel] Risk level of a behavior or an event.
  const GetZeroTrustRiskBehaviorBehaviors({
    required this.description,
    required this.enabled,
    required this.name,
    required this.points,
    required this.riskLevel,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'enabled': enabled,
      'name': name,
      'points': points,
      'riskLevel': riskLevel,
    };
  }

  factory GetZeroTrustRiskBehaviorBehaviors.fromMap(Map<String, dynamic> map) {
    return GetZeroTrustRiskBehaviorBehaviors(
      description: pulumi.Input.fromValue(map['description'] as String),
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      name: pulumi.Input.fromValue(map['name'] as String),
      points: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['points'])),
      riskLevel: pulumi.Input.fromValue(map['riskLevel'] as String),
    );
  }
}
