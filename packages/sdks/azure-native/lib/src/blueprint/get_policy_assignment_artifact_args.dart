// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_blueprint_get_policy_assignment_artifact_args_doc}
/// Arguments for getPolicyAssignmentArtifact.
/// {@endtemplate}
/// {@macro pulumi_blueprint_get_policy_assignment_artifact_args_doc}
class const GetPolicyAssignmentArtifactArgs({
  /// Name of the blueprint artifact.
  required final pulumi.Input<String> artifactName,

  /// Name of the blueprint definition.
  required final pulumi.Input<String> blueprintName,

  /// The scope of the resource. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroup}'), subscription (format: '/subscriptions/{subscriptionId}').
  required final pulumi.Input<String> resourceScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactName': artifactName,
      'blueprintName': blueprintName,
      'resourceScope': resourceScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactName: pulumi.decodeInput(
        map['artifactName'],
        pulumi.decodeString,
      ),
      blueprintName: pulumi.decodeInput(
        map['blueprintName'],
        pulumi.decodeString,
      ),
      resourceScope: pulumi.decodeInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
    );
  }
}
