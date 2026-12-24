// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed application policy.
class const ApplicationPolicyResponse({
  /// The policy name
  final pulumi.Input<String?>? name,

  /// The policy parameters.
  final pulumi.Input<String?>? parameters,

  /// The policy definition Id.
  final pulumi.Input<String?>? policyDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'parameters': ?parameters,
      'policyDefinitionId': ?policyDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
      policyDefinitionId: pulumi.decodeOptionalInput(
        map['policyDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
