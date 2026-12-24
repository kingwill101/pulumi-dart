// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_value_response.dart';

/// Result data returned by getPolicyAssignmentArtifact.
class const GetPolicyAssignmentArtifactResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Artifacts which need to be deployed before the specified artifact.
  final List<String>? dependsOn,

  /// Multi-line explain this resource.
  final String? description,

  /// One-liner string explain this resource.
  final String? displayName,

  /// String Id used to locate any resource on Azure.
  final String? id,

  /// Specifies the kind of blueprint artifact.
  /// Expected value is 'policyAssignment'.
  final String? kind,

  /// Name of this resource.
  final String? name,

  /// Parameter values for the policy definition.
  final Map<String, ParameterValueResponse>? parameters,

  /// Azure resource ID of the policy definition.
  final String? policyDefinitionId,

  /// Name of the resource group placeholder to which the policy will be assigned.
  final String? resourceGroup,

  /// Type of this resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dependsOn': ?dependsOn,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ParameterValueResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policyDefinitionId': ?policyDefinitionId,
      'resourceGroup': ?resourceGroup,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dependsOn: pulumi.decodeOptional(
        map['dependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterValueResponse.fromMap),
      ),
      policyDefinitionId: pulumi.decodeOptional(
        map['policyDefinitionId'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptional(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
