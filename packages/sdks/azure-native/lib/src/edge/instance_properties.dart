// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reconciliation_policy_properties.dart';

/// Instance Properties
class const InstanceProperties({
  /// State of instance
  final pulumi.Input<dynamic>? activeState,

  /// Reconciliation policy of instance
  final pulumi.Input<ReconciliationPolicyProperties?>? reconciliationPolicy,

  /// Scope of instance
  final pulumi.Input<String?>? solutionScope,

  /// Solution version of instance
  required final pulumi.Input<String> solutionVersionId,

  /// Target of instance
  required final pulumi.Input<String> targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeState': ?activeState,
      'reconciliationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ReconciliationPolicyProperties,
            Map<String, dynamic>
          >(reconciliationPolicy, (value) => value.toMap()),
      'solutionScope': ?solutionScope,
      'solutionVersionId': solutionVersionId,
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeState: pulumi.decodeOptionalInput(
        map['activeState'],
        (value) => value,
      ),
      reconciliationPolicy: pulumi.decodeOptionalObjectInput(
        map['reconciliationPolicy'],
        ReconciliationPolicyProperties.fromMap,
      ),
      solutionScope: pulumi.decodeOptionalInput(
        map['solutionScope'],
        pulumi.decodeString,
      ),
      solutionVersionId: pulumi.decodeInput(
        map['solutionVersionId'],
        pulumi.decodeString,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
