// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_label.dart';
import 'deployment_target.dart';

/// Input properties used for looking up and filtering Deployment resources.
class const DeploymentState({
  /// Set the policy to use for creating new resources. Only used on
  /// create and update. Valid values are `CREATE_OR_ACQUIRE` (default) or
  /// `ACQUIRE`. If set to `ACQUIRE` and resources do not already exist,
  /// the deployment will fail. Note that updating this field does not
  /// actually affect the deployment, just how it is updated.
  /// Default value is `CREATE_OR_ACQUIRE`.
  /// Possible values are: `ACQUIRE`, `CREATE_OR_ACQUIRE`.
  final pulumi.Input<String?>? createPolicy,

  /// Set the policy to use for deleting new resources on update/delete.
  /// Valid values are `DELETE` (default) or `ABANDON`. If `DELETE`,
  /// resource is deleted after removal from Deployment Manager. If
  /// `ABANDON`, the resource is only removed from Deployment Manager
  /// and is not actually deleted. Note that updating this field does not
  /// actually change the deployment, just how it is updated.
  /// Default value is `DELETE`.
  /// Possible values are: `ABANDON`, `DELETE`.
  final pulumi.Input<String?>? deletePolicy,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Unique identifier for deployment. Output only.
  final pulumi.Input<String?>? deploymentId,

  /// Optional user-provided description of deployment.
  final pulumi.Input<String?>? description,

  /// Key-value pairs to apply to this labels.
  /// Structure is documented below.
  final pulumi.Input<List<DeploymentLabel>?>? labels,

  /// Output only. URL of the manifest representing the last manifest that
  /// was successfully deployed.
  final pulumi.Input<String?>? manifest,

  /// Unique name for the deployment
  final pulumi.Input<String?>? name,

  /// If set to true, a deployment is created with "shell" resources
  /// that are not actually instantiated. This allows you to preview a
  /// deployment. It can be updated to false to actually deploy
  /// with real resources.
  /// ~&gt;**NOTE:** Deployment Manager does not allow update
  /// of a deployment in preview (unless updating to preview=false). Thus,
  /// the provider will force-recreate deployments if either preview is updated
  /// to true or if other fields are updated while preview is true.
  final pulumi.Input<bool?>? preview,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Output only. Server defined URL for the resource.
  final pulumi.Input<String?>? selfLink,

  /// Parameters that define your deployment, including the deployment
  /// configuration and relevant templates.
  /// Structure is documented below.
  final pulumi.Input<DeploymentTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createPolicy': ?createPolicy,
      'deletePolicy': ?deletePolicy,
      'deletionPolicy': ?deletionPolicy,
      'deploymentId': ?deploymentId,
      'description': ?description,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<DeploymentLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'manifest': ?manifest,
      'name': ?name,
      'preview': ?preview,
      'project': ?project,
      'selfLink': ?selfLink,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createPolicy: pulumi.decodeOptionalInput(
        map['createPolicy'],
        pulumi.decodeString,
      ),
      deletePolicy: pulumi.decodeOptionalInput(
        map['deletePolicy'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, DeploymentLabel.fromMap),
      ),
      manifest: pulumi.decodeOptionalInput(
        map['manifest'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      preview: pulumi.decodeOptionalInput(map['preview'], pulumi.decodeBool),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DeploymentTarget.fromMap,
      ),
    );
  }
}
