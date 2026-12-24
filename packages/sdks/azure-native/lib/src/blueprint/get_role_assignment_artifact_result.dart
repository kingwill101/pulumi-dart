// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRoleAssignmentArtifact.
class const GetRoleAssignmentArtifactResult({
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
  /// Expected value is 'roleAssignment'.
  final String? kind,

  /// Name of this resource.
  final String? name,

  /// Array of user or group identities in Azure Active Directory. The roleDefinition will apply to each identity.
  final dynamic principalIds,

  /// RoleAssignment will be scope to this resourceGroup. If empty, it scopes to the subscription.
  final String? resourceGroup,

  /// Azure resource ID of the RoleDefinition.
  final String? roleDefinitionId,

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
      'principalIds': ?principalIds,
      'resourceGroup': ?resourceGroup,
      'roleDefinitionId': ?roleDefinitionId,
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
      principalIds: pulumi.decodeOptional(
        map['principalIds'],
        (value) => value,
      ),
      resourceGroup: pulumi.decodeOptional(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptional(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
