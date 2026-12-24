// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of goal template property.
class const GoalTemplateProperties({
  /// Type of Goal Template created by customer
  required final pulumi.Input<dynamic> goalType,

  /// Regional recovery point objective specified by customer. eg, PT15M for 15 minutes
  final pulumi.Input<String?>? regionalRecoveryPointObjective,

  /// Regional recovery time objective specified by customer. eg, PT15M for 15 minutes
  final pulumi.Input<String?>? regionalRecoveryTimeObjective,

  /// Option specified by customer under disaster recovery section of goal template
  final pulumi.Input<dynamic>? requireDisasterRecovery,

  /// Option specified by customer under high availability section of goal template
  final pulumi.Input<dynamic>? requireHighAvailability,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goalType': goalType,
      'regionalRecoveryPointObjective': ?regionalRecoveryPointObjective,
      'regionalRecoveryTimeObjective': ?regionalRecoveryTimeObjective,
      'requireDisasterRecovery': ?requireDisasterRecovery,
      'requireHighAvailability': ?requireHighAvailability,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goalType: pulumi.decodeInput(map['goalType'], (value) => value),
      regionalRecoveryPointObjective: pulumi.decodeOptionalInput(
        map['regionalRecoveryPointObjective'],
        pulumi.decodeString,
      ),
      regionalRecoveryTimeObjective: pulumi.decodeOptionalInput(
        map['regionalRecoveryTimeObjective'],
        pulumi.decodeString,
      ),
      requireDisasterRecovery: pulumi.decodeOptionalInput(
        map['requireDisasterRecovery'],
        (value) => value,
      ),
      requireHighAvailability: pulumi.decodeOptionalInput(
        map['requireHighAvailability'],
        (value) => value,
      ),
    );
  }
}
