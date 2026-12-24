// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Attack path notification source
class const NotificationsSourceAttackPathResponse({
  /// Defines the minimal attach path risk level which will be sent as email notifications
  final pulumi.Input<String?>? minimalRiskLevel,

  /// The source type that will trigger the notification
  /// Expected value is 'AttackPath'.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimalRiskLevel': ?minimalRiskLevel,
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimalRiskLevel: pulumi.decodeOptionalInput(
        map['minimalRiskLevel'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
