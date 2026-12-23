// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ZeroTrustRiskBehaviorBehaviors {
  /// Whether the behavior counts toward the risk score.
  final pulumi.Input<bool> enabled;
  /// Risk score points of the behavior. A null value is the same as an omitted value.
  final pulumi.Input<int?>? points;
  /// Risk level of a behavior or an event.
  /// Available values: "info", "low", "medium", "high".
  final pulumi.Input<String?>? riskLevel;

  /// Creates a new [ZeroTrustRiskBehaviorBehaviors].
  /// [enabled] Whether the behavior counts toward the risk score.
  /// [points] Risk score points of the behavior. A null value is the same as an omitted value.
  /// [riskLevel] Risk level of a behavior or an event.
  const ZeroTrustRiskBehaviorBehaviors({
    required this.enabled,
    this.points,
    this.riskLevel,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'points': ?points,
      'riskLevel': ?riskLevel,
    };
  }

  factory ZeroTrustRiskBehaviorBehaviors.fromMap(Map<String, dynamic> map) {
    return ZeroTrustRiskBehaviorBehaviors(
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      points: (() { final guardedValue = map['points']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      riskLevel: (() { final guardedValue = map['riskLevel']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
