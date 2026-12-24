// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_definitions_value_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPolicyDefinitionAtManagementGroup.
class GetPolicyDefinitionAtManagementGroupResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The policy definition description.
  final String? description;

  /// The display name of the policy definition.
  final String? displayName;

  /// The ID of the policy definition.
  final String? id;

  /// The policy definition metadata.  Metadata is an open ended object and is typically a collection of key value pairs.
  final dynamic metadata;

  /// The policy definition mode. Some examples are All, Indexed, Microsoft.KeyVault.Data.
  final String? mode;

  /// The name of the policy definition.
  final String? name;

  /// The parameter definitions for parameters used in the policy rule. The keys are the parameter names.
  final Map<String, ParameterDefinitionsValueResponse>? parameters;

  /// The policy rule.
  final dynamic policyRule;

  /// The type of policy definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
  final String? policyType;

  /// The system metadata relating to this resource.
  final SystemDataResponse? systemData;

  /// The type of the resource (Microsoft.Authorization/policyDefinitions).
  final String? type;

  /// The policy definition version in #.#.# format.
  final String? version;

  /// A list of available versions for this policy definition.
  final List<String>? versions;

  /// Creates a new [GetPolicyDefinitionAtManagementGroupResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [description] The policy definition description.
  /// [displayName] The display name of the policy definition.
  /// [id] The ID of the policy definition.
  /// [metadata] The policy definition metadata.  Metadata is an open ended object and is typically a collection of key value pairs.
  /// [mode] The policy definition mode. Some examples are All, Indexed, Microsoft.KeyVault.Data.
  /// [name] The name of the policy definition.
  /// [parameters] The parameter definitions for parameters used in the policy rule. The keys are the parameter names.
  /// [policyRule] The policy rule.
  /// [policyType] The type of policy definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
  /// [systemData] The system metadata relating to this resource.
  /// [type] The type of the resource (Microsoft.Authorization/policyDefinitions).
  /// [version] The policy definition version in #.#.# format.
  /// [versions] A list of available versions for this policy definition.
  new({
    this.azureApiVersion,
    this.description,
    this.displayName,
    this.id,
    this.metadata,
    String? mode,
    this.name,
    this.parameters,
    this.policyRule,
    this.policyType,
    this.systemData,
    this.type,
    this.version,
    this.versions,
  }) : mode = mode ?? 'Indexed';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'metadata': ?metadata,
      'mode': ?mode,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ParameterDefinitionsValueResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policyRule': ?policyRule,
      'policyType': ?policyType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'version': ?version,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterDefinitionsValueResponse.fromMap,
        ),
      ),
      policyRule: pulumi.decodeOptional(map['policyRule'], (value) => value),
      policyType: pulumi.decodeOptional(map['policyType'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
