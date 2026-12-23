// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'scope_target_target_identifier.dart';

class ScopeTarget {
  /// AWS Region for the scope.
  final pulumi.Input<String> region;
  /// Pair of identifying information for a scope.
  final pulumi.Input<ScopeTargetTargetIdentifier> targetIdentifier;

  /// Creates a new [ScopeTarget].
  /// [region] AWS Region for the scope.
  /// [targetIdentifier] Pair of identifying information for a scope.
  const ScopeTarget({
    required this.region,
    required this.targetIdentifier,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': region,
      'targetIdentifier': pulumi.Input.mapInputValue<ScopeTargetTargetIdentifier, Map<String, dynamic>>(targetIdentifier, (value) => value.toMap()),
    };
  }

  factory ScopeTarget.fromMap(Map<String, dynamic> map) {
    return ScopeTarget(
      region: pulumi.Input.fromValue(map['region'] as String),
      targetIdentifier: pulumi.Input.fromValue(ScopeTargetTargetIdentifier.fromMap((map['targetIdentifier']! as Map).cast<String, dynamic>())),
    );
  }
}
