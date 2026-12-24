// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_definitions_value_response.dart';
import 'policy_definition_group_response.dart';
import 'policy_definition_reference_response.dart';
import 'system_data_response.dart';

/// The policy set definition version.
class const PolicySetDefinitionVersionResponse({
  /// The policy set definition description.
  final pulumi.Input<String?>? description,

  /// The display name of the policy set definition.
  final pulumi.Input<String?>? displayName,

  /// The ID of the policy set definition version.
  required final pulumi.Input<String> id,

  /// The policy set definition metadata.  Metadata is an open ended object and is typically a collection of key value pairs.
  final pulumi.Input<dynamic>? metadata,

  /// The name of the policy set definition version.
  required final pulumi.Input<String> name,

  /// The policy set definition parameters that can be used in policy definition references.
  final pulumi.Input<Map<String, ParameterDefinitionsValueResponse>?>?
  parameters,

  /// The metadata describing groups of policy definition references within the policy set definition.
  final pulumi.Input<List<PolicyDefinitionGroupResponse>?>?
  policyDefinitionGroups,

  /// An array of policy definition references.
  required final pulumi.Input<List<PolicyDefinitionReferenceResponse>>
  policyDefinitions,

  /// The type of policy definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
  final pulumi.Input<String?>? policyType,

  /// The system metadata relating to this resource.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource (Microsoft.Authorization/policySetDefinitions/versions).
  required final pulumi.Input<String> type,

  /// The policy set definition version in #.#.# format.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'id': id,
      'metadata': ?metadata,
      'name': name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterDefinitionsValueResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterDefinitionsValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyDefinitionGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyDefinitionGroupResponse>,
            List<Map<String, dynamic>>
          >(
            policyDefinitionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyDefinitionGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyDefinitions':
          pulumi.Input.mapInputValue<
            List<PolicyDefinitionReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            policyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyDefinitionReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyType': ?policyType,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterDefinitionsValueResponse.fromMap,
        ),
      ),
      policyDefinitionGroups: pulumi.decodeOptionalInput(
        map['policyDefinitionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyDefinitionGroupResponse.fromMap,
        ),
      ),
      policyDefinitions: pulumi.decodeInput(
        map['policyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyDefinitionReferenceResponse.fromMap,
        ),
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
