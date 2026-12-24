// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_policy_set_definition_policy_definition_group.dart';
import 'group_policy_set_definition_policy_definition_reference.dart';

/// {@template pulumi_management_group_policy_set_definition_group_policy_set_definition_args_doc}
/// The set of arguments for GroupPolicySetDefinition.
/// {@endtemplate}
/// {@macro pulumi_management_group_policy_set_definition_group_policy_set_definition_args_doc}
class const GroupPolicySetDefinitionArgs({
  /// The description of this Policy Set Definition.
  final pulumi.Input<String?>? description,

  /// The display name of this Policy Set Definition.
  required final pulumi.Input<String> displayName,

  /// The ID of the Management Group where this Policy Set Definition should be created. Changing this forces a new Policy Set Definition to be created.
  required final pulumi.Input<String> managementGroupId,

  /// The metadata for the Policy Set Definition in JSON format.
  final pulumi.Input<String?>? metadata,

  /// The name which should be used for this Policy Set Definition. Changing this forces a new Policy Set Definition to be created.
  final pulumi.Input<String?>? name,

  /// The parameters for the Policy Set Definition in JSON format. Reducing the number of parameters forces a new resource to be created.
  final pulumi.Input<String?>? parameters,

  /// One or more `policyDefinitionGroup` blocks as defined below.
  final pulumi.Input<List<GroupPolicySetDefinitionPolicyDefinitionGroup>?>?
  policyDefinitionGroups,

  /// One or more `policyDefinitionReference` blocks as defined below.
  required final pulumi.Input<
    List<GroupPolicySetDefinitionPolicyDefinitionReference>
  >
  policyDefinitionReferences,

  /// The Policy Set Definition type. Possible values are `BuiltIn`, `Custom`, `NotSpecified`, and `Static`. Changing this forces a new Policy Set Definition to be created.
  required final pulumi.Input<String> policyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'managementGroupId': managementGroupId,
      'metadata': ?metadata,
      'name': ?name,
      'parameters': ?parameters,
      'policyDefinitionGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupPolicySetDefinitionPolicyDefinitionGroup>,
            List<Map<String, dynamic>>
          >(
            policyDefinitionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GroupPolicySetDefinitionPolicyDefinitionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyDefinitionReferences':
          pulumi.Input.mapInputValue<
            List<GroupPolicySetDefinitionPolicyDefinitionReference>,
            List<Map<String, dynamic>>
          >(
            policyDefinitionReferences,
            (value) =>
                pulumi.Input.encodeList<
                  GroupPolicySetDefinitionPolicyDefinitionReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyType': policyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
      policyDefinitionGroups: pulumi.decodeOptionalInput(
        map['policyDefinitionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupPolicySetDefinitionPolicyDefinitionGroup.fromMap,
        ),
      ),
      policyDefinitionReferences: pulumi.decodeInput(
        map['policyDefinitionReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupPolicySetDefinitionPolicyDefinitionReference.fromMap,
        ),
      ),
      policyType: pulumi.decodeInput(map['policyType'], pulumi.decodeString),
    );
  }
}
