// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPolicyDefintionBuiltIn.
class const GetPolicyDefintionBuiltInResult({
  /// The Description of the Policy.
  final String? description,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? managementGroupName,

  /// Any Metadata defined in the Policy.
  final String? metadata,

  /// The Mode of the Policy.
  final String? mode,
  final String? name,

  /// Any Parameters defined in the Policy.
  final String? parameters,

  /// The Rule as defined (in JSON) in the Policy.
  final String? policyRule,

  /// The Type of the Policy. Possible values are `BuiltIn`, `Custom` and `NotSpecified`.
  final String? policyType,

  /// A list of role definition id extracted from `policyRule` required for remediation.
  final List<String>? roleDefinitionIds,

  /// The Type of Policy.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'managementGroupName': ?managementGroupName,
      'metadata': ?metadata,
      'mode': ?mode,
      'name': ?name,
      'parameters': ?parameters,
      'policyRule': ?policyRule,
      'policyType': ?policyType,
      'roleDefinitionIds': ?roleDefinitionIds,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managementGroupName: pulumi.decodeOptional(
        map['managementGroupName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptional(map['metadata'], pulumi.decodeString),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(map['parameters'], pulumi.decodeString),
      policyRule: pulumi.decodeOptional(map['policyRule'], pulumi.decodeString),
      policyType: pulumi.decodeOptional(map['policyType'], pulumi.decodeString),
      roleDefinitionIds: pulumi.decodeOptional(
        map['roleDefinitionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
