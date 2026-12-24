// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_target_target_identifier.dart';

class const ScopeTarget({
  /// AWS Region for the scope.
  required final pulumi.Input<String> region,

  /// Pair of identifying information for a scope.
  required final pulumi.Input<ScopeTargetTargetIdentifier> targetIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': region,
      'targetIdentifier':
          pulumi.Input.mapInputValue<
            ScopeTargetTargetIdentifier,
            Map<String, dynamic>
          >(targetIdentifier, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      targetIdentifier: pulumi.decodeObjectInput(
        map['targetIdentifier'],
        ScopeTargetTargetIdentifier.fromMap,
      ),
    );
  }
}
