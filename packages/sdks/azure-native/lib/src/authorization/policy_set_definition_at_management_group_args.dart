// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_definitions_value.dart';
import 'policy_definition_group.dart';
import 'policy_definition_reference.dart';

/// {@template pulumi_authorization_policy_set_definition_at_management_group_args_doc}
/// The set of arguments for PolicySetDefinitionAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_policy_set_definition_at_management_group_args_doc}
class const PolicySetDefinitionAtManagementGroupArgs({
  /// The policy set definition description.
  final pulumi.Input<String?>? description,

  /// The display name of the policy set definition.
  final pulumi.Input<String?>? displayName,

  /// The ID of the management group.
  required final pulumi.Input<String> managementGroupId,

  /// The policy set definition metadata.  Metadata is an open ended object and is typically a collection of key value pairs.
  final pulumi.Input<dynamic>? metadata,

  /// The policy set definition parameters that can be used in policy definition references.
  final pulumi.Input<Map<String, ParameterDefinitionsValue>?>? parameters,

  /// The metadata describing groups of policy definition references within the policy set definition.
  final pulumi.Input<List<PolicyDefinitionGroup>?>? policyDefinitionGroups,

  /// An array of policy definition references.
  required final pulumi.Input<List<PolicyDefinitionReference>>
  policyDefinitions,

  /// The name of the policy set definition to create.
  final pulumi.Input<String?>? policySetDefinitionName,

  /// The type of policy set definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
  final pulumi.Input<dynamic>? policyType,

  /// The policy set definition version in #.#.# format.
  final pulumi.Input<String?>? version,

  /// A list of available versions for this policy set definition.
  final pulumi.Input<List<String>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'managementGroupId': managementGroupId,
      'metadata': ?metadata,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterDefinitionsValue>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterDefinitionsValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyDefinitionGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyDefinitionGroup>,
            List<Map<String, dynamic>>
          >(
            policyDefinitionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyDefinitionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyDefinitions':
          pulumi.Input.mapInputValue<
            List<PolicyDefinitionReference>,
            List<Map<String, dynamic>>
          >(
            policyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyDefinitionReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policySetDefinitionName': ?policySetDefinitionName,
      'policyType': ?policyType,
      'version': ?version,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterDefinitionsValue.fromMap),
      ),
      policyDefinitionGroups: pulumi.decodeOptionalInput(
        map['policyDefinitionGroups'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyDefinitionGroup.fromMap),
      ),
      policyDefinitions: pulumi.decodeInput(
        map['policyDefinitions'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyDefinitionReference.fromMap),
      ),
      policySetDefinitionName: pulumi.decodeOptionalInput(
        map['policySetDefinitionName'],
        pulumi.decodeString,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        (value) => value,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
