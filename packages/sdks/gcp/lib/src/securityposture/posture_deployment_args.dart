// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityposture_posture_deployment_posture_deployment_args_doc}
/// The set of arguments for PostureDeployment.
/// {@endtemplate}
/// {@macro pulumi_securityposture_posture_deployment_posture_deployment_args_doc}
class const PostureDeploymentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the posture deployment.
  final pulumi.Input<String?>? description,

  /// The location of the resource, eg. global`.
  required final pulumi.Input<String> location,

  /// The parent of the resource, an organization. Format should be `organizations/{organization_id}`.
  required final pulumi.Input<String> parent,

  /// ID of the posture deployment.
  required final pulumi.Input<String> postureDeploymentId,

  /// Relative name of the posture which needs to be deployed. It should be in the format:
  /// organizations/{organization_id}/locations/{location}/postures/{posture_id}
  required final pulumi.Input<String> postureId,

  /// Revision_id the posture which needs to be deployed.
  required final pulumi.Input<String> postureRevisionId,

  /// The resource on which the posture should be deployed. This can be in one of the following formats:
  /// projects/{project_number},
  /// folders/{folder_number},
  /// organizations/{organization_id}
  required final pulumi.Input<String> targetResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'location': location,
      'parent': parent,
      'postureDeploymentId': postureDeploymentId,
      'postureId': postureId,
      'postureRevisionId': postureRevisionId,
      'targetResource': targetResource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      postureDeploymentId: pulumi.decodeInput(
        map['postureDeploymentId'],
        pulumi.decodeString,
      ),
      postureId: pulumi.decodeInput(map['postureId'], pulumi.decodeString),
      postureRevisionId: pulumi.decodeInput(
        map['postureRevisionId'],
        pulumi.decodeString,
      ),
      targetResource: pulumi.decodeInput(
        map['targetResource'],
        pulumi.decodeString,
      ),
    );
  }
}
