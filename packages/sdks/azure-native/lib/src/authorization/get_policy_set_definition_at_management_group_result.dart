// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_definitions_value_response.dart';
import 'policy_definition_group_response.dart';
import 'policy_definition_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPolicySetDefinitionAtManagementGroup.
class const GetPolicySetDefinitionAtManagementGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The policy set definition description.
  final String? description,

  /// The display name of the policy set definition.
  final String? displayName,

  /// The ID of the policy set definition.
  final String? id,

  /// The policy set definition metadata.  Metadata is an open ended object and is typically a collection of key value pairs.
  final dynamic metadata,

  /// The name of the policy set definition.
  final String? name,

  /// The policy set definition parameters that can be used in policy definition references.
  final Map<String, ParameterDefinitionsValueResponse>? parameters,

  /// The metadata describing groups of policy definition references within the policy set definition.
  final List<PolicyDefinitionGroupResponse>? policyDefinitionGroups,

  /// An array of policy definition references.
  final List<PolicyDefinitionReferenceResponse>? policyDefinitions,

  /// The type of policy set definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
  final String? policyType,

  /// The system metadata relating to this resource.
  final SystemDataResponse? systemData,

  /// The type of the resource (Microsoft.Authorization/policySetDefinitions).
  final String? type,

  /// The policy set definition version in #.#.# format.
  final String? version,

  /// A list of available versions for this policy set definition.
  final List<String>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ParameterDefinitionsValueResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policyDefinitionGroups': ?switch (policyDefinitionGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PolicyDefinitionGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policyDefinitions': ?switch (policyDefinitions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PolicyDefinitionReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterDefinitionsValueResponse.fromMap,
        ),
      ),
      policyDefinitionGroups: pulumi.decodeOptional(
        map['policyDefinitionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyDefinitionGroupResponse.fromMap,
        ),
      ),
      policyDefinitions: pulumi.decodeOptional(
        map['policyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyDefinitionReferenceResponse.fromMap,
        ),
      ),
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
