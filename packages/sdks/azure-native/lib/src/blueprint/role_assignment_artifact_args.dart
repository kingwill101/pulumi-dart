// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_blueprint_role_assignment_artifact_args_doc}
/// The set of arguments for RoleAssignmentArtifact.
/// {@endtemplate}
/// {@macro pulumi_blueprint_role_assignment_artifact_args_doc}
class const RoleAssignmentArtifactArgs({
  /// Name of the blueprint artifact.
  final pulumi.Input<String?>? artifactName,

  /// Name of the blueprint definition.
  required final pulumi.Input<String> blueprintName,

  /// Artifacts which need to be deployed before the specified artifact.
  final pulumi.Input<List<String>?>? dependsOn,

  /// Multi-line explain this resource.
  final pulumi.Input<String?>? description,

  /// One-liner string explain this resource.
  final pulumi.Input<String?>? displayName,

  /// Specifies the kind of blueprint artifact.
  /// Expected value is 'roleAssignment'.
  required final pulumi.Input<String> kind,

  /// Array of user or group identities in Azure Active Directory. The roleDefinition will apply to each identity.
  required final pulumi.Input<dynamic> principalIds,

  /// RoleAssignment will be scope to this resourceGroup. If empty, it scopes to the subscription.
  final pulumi.Input<String?>? resourceGroup,

  /// The scope of the resource. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroup}'), subscription (format: '/subscriptions/{subscriptionId}').
  required final pulumi.Input<String> resourceScope,

  /// Azure resource ID of the RoleDefinition.
  required final pulumi.Input<String> roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactName': ?artifactName,
      'blueprintName': blueprintName,
      'dependsOn': ?dependsOn,
      'description': ?description,
      'displayName': ?displayName,
      'kind': kind,
      'principalIds': principalIds,
      'resourceGroup': ?resourceGroup,
      'resourceScope': resourceScope,
      'roleDefinitionId': roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactName: pulumi.decodeOptionalInput(
        map['artifactName'],
        pulumi.decodeString,
      ),
      blueprintName: pulumi.decodeInput(
        map['blueprintName'],
        pulumi.decodeString,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      principalIds: pulumi.decodeInput(map['principalIds'], (value) => value),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceScope: pulumi.decodeInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
