// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustRiskBehaviorBehaviors({
  /// Whether the behavior counts toward the risk score.
  required final pulumi.Input<bool> enabled,

  /// Risk score points of the behavior. A null value is the same as an omitted value.
  final pulumi.Input<int?>? points,

  /// Risk level of a behavior or an event.
  /// Available values: "info", "low", "medium", "high".
  final pulumi.Input<String?>? riskLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'points': ?points,
      'riskLevel': ?riskLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      points: pulumi.decodeOptionalInput(map['points'], pulumi.decodeInt),
      riskLevel: pulumi.decodeOptionalInput(
        map['riskLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
