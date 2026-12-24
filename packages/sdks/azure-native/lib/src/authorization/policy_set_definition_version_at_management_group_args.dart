// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_definitions_value.dart';
import 'policy_definition_group.dart';
import 'policy_definition_reference.dart';

/// {@template pulumi_authorization_policy_set_definition_version_at_management_group_args_doc}
/// The set of arguments for PolicySetDefinitionVersionAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_policy_set_definition_version_at_management_group_args_doc}
class const PolicySetDefinitionVersionAtManagementGroupArgs({
  /// The policy set definition description.
  final pulumi.Input<String?>? description,

  /// The display name of the policy set definition.
  final pulumi.Input<String?>? displayName,

  /// The name of the management group. The name is case insensitive.
  required final pulumi.Input<String> managementGroupName,

  /// The policy set definition metadata.  Metadata is an open ended object and is typically a collection of key value pairs.
  final pulumi.Input<dynamic>? metadata,

  /// The policy set definition parameters that can be used in policy definition references.
  final pulumi.Input<Map<String, ParameterDefinitionsValue>?>? parameters,

  /// The metadata describing groups of policy definition references within the policy set definition.
  final pulumi.Input<List<PolicyDefinitionGroup>?>? policyDefinitionGroups,

  /// The policy set definition version.  The format is x.y.z where x is the major version number, y is the minor version number, and z is the patch number
  final pulumi.Input<String?>? policyDefinitionVersion,

  /// An array of policy definition references.
  required final pulumi.Input<List<PolicyDefinitionReference>>
  policyDefinitions,

  /// The name of the policy set definition.
  required final pulumi.Input<String> policySetDefinitionName,

  /// The type of policy definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
  final pulumi.Input<dynamic>? policyType,

  /// The policy set definition version in #.#.# format.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'managementGroupName': managementGroupName,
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
      'policyDefinitionVersion': ?policyDefinitionVersion,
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
      'policySetDefinitionName': policySetDefinitionName,
      'policyType': ?policyType,
      'version': ?version,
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
      managementGroupName: pulumi.decodeInput(
        map['managementGroupName'],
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
      policyDefinitionVersion: pulumi.decodeOptionalInput(
        map['policyDefinitionVersion'],
        pulumi.decodeString,
      ),
      policyDefinitions: pulumi.decodeInput(
        map['policyDefinitions'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyDefinitionReference.fromMap),
      ),
      policySetDefinitionName: pulumi.decodeInput(
        map['policySetDefinitionName'],
        pulumi.decodeString,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        (value) => value,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
