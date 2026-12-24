// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_set_definition_policy_definition_group.dart';
import 'get_policy_set_definition_policy_definition_reference.dart';

/// Result data returned by getPolicySetDefinition.
class const GetPolicySetDefinitionResult({
  /// The description of this policy definition group.
  final String? description,

  /// The display name of this policy definition group.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? managementGroupName,

  /// Any Metadata defined in the Policy Set Definition.
  final String? metadata,

  /// The name of this policy definition group.
  final String? name,

  /// The mapping of the parameter values for the referenced policy rule. The keys are the parameter names.
  final String? parameters,

  /// One or more `policyDefinitionGroup` blocks as defined below.
  final List<GetPolicySetDefinitionPolicyDefinitionGroup>?
  policyDefinitionGroups,

  /// One or more `policyDefinitionReference` blocks as defined below.
  final List<GetPolicySetDefinitionPolicyDefinitionReference>?
  policyDefinitionReferences,

  /// The policy definitions contained within the policy set definition.
  final String? policyDefinitions,

  /// The Type of the Policy Set Definition.
  final String? policyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'managementGroupName': ?managementGroupName,
      'metadata': ?metadata,
      'name': ?name,
      'parameters': ?parameters,
      'policyDefinitionGroups': ?switch (policyDefinitionGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPolicySetDefinitionPolicyDefinitionGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policyDefinitionReferences': ?switch (policyDefinitionReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPolicySetDefinitionPolicyDefinitionReference,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policyDefinitions': ?policyDefinitions,
      'policyType': ?policyType,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(map['parameters'], pulumi.decodeString),
      policyDefinitionGroups: pulumi.decodeOptional(
        map['policyDefinitionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPolicySetDefinitionPolicyDefinitionGroup.fromMap,
        ),
      ),
      policyDefinitionReferences: pulumi.decodeOptional(
        map['policyDefinitionReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPolicySetDefinitionPolicyDefinitionReference.fromMap,
        ),
      ),
      policyDefinitions: pulumi.decodeOptional(
        map['policyDefinitions'],
        pulumi.decodeString,
      ),
      policyType: pulumi.decodeOptional(map['policyType'], pulumi.decodeString),
    );
  }
}
