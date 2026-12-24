// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_definitions_value.dart';

/// {@template pulumi_authorization_policy_definition_at_management_group_args_doc}
/// The set of arguments for PolicyDefinitionAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_policy_definition_at_management_group_args_doc}
class PolicyDefinitionAtManagementGroupArgs {
  /// The policy definition description.
  final pulumi.Input<String?>? description;

  /// The display name of the policy definition.
  final pulumi.Input<String?>? displayName;

  /// The ID of the management group.
  final pulumi.Input<String> managementGroupId;

  /// The policy definition metadata.  Metadata is an open ended object and is typically a collection of key value pairs.
  final pulumi.Input<dynamic>? metadata;

  /// The policy definition mode. Some examples are All, Indexed, Microsoft.KeyVault.Data.
  final pulumi.Input<String?>? mode;

  /// The parameter definitions for parameters used in the policy rule. The keys are the parameter names.
  final pulumi.Input<Map<String, ParameterDefinitionsValue>?>? parameters;

  /// The name of the policy definition to create.
  final pulumi.Input<String?>? policyDefinitionName;

  /// The policy rule.
  final pulumi.Input<dynamic>? policyRule;

  /// The type of policy definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
  final pulumi.Input<dynamic>? policyType;

  /// The policy definition version in #.#.# format.
  final pulumi.Input<String?>? version;

  /// A list of available versions for this policy definition.
  final pulumi.Input<List<String>?>? versions;

  /// Creates a new [PolicyDefinitionAtManagementGroupArgs].
  /// [description] The policy definition description.
  /// [displayName] The display name of the policy definition.
  /// [managementGroupId] The ID of the management group.
  /// [metadata] The policy definition metadata.  Metadata is an open ended object and is typically a collection of key value pairs.
  /// [mode] The policy definition mode. Some examples are All, Indexed, Microsoft.KeyVault.Data.
  /// [parameters] The parameter definitions for parameters used in the policy rule. The keys are the parameter names.
  /// [policyDefinitionName] The name of the policy definition to create.
  /// [policyRule] The policy rule.
  /// [policyType] The type of policy definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
  /// [version] The policy definition version in #.#.# format.
  /// [versions] A list of available versions for this policy definition.
  new({
    this.description,
    this.displayName,
    required this.managementGroupId,
    this.metadata,
    pulumi.Input<String?>? mode,
    this.parameters,
    this.policyDefinitionName,
    this.policyRule,
    this.policyType,
    this.version,
    this.versions,
  }) : mode = mode ?? pulumi.Input.fromValue('Indexed');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'managementGroupId': managementGroupId,
      'metadata': ?metadata,
      'mode': ?mode,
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
      'policyDefinitionName': ?policyDefinitionName,
      'policyRule': ?policyRule,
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
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterDefinitionsValue.fromMap),
      ),
      policyDefinitionName: pulumi.decodeOptionalInput(
        map['policyDefinitionName'],
        pulumi.decodeString,
      ),
      policyRule: pulumi.decodeOptionalInput(
        map['policyRule'],
        (value) => value,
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
