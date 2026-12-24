// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_environment_api_revision_deployment_environment_api_revision_deployment_args_doc}
/// The set of arguments for EnvironmentApiRevisionDeployment.
/// {@endtemplate}
/// {@macro pulumi_apigee_environment_api_revision_deployment_environment_api_revision_deployment_args_doc}
class const EnvironmentApiRevisionDeploymentArgs({
  /// Apigee API proxy name.
  required final pulumi.Input<String> api,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Apigee environment name.
  required final pulumi.Input<String> environment,

  /// Apigee organization ID.
  required final pulumi.Input<String> orgId,

  /// If true, replaces other deployed revisions of this proxy in the environment.
  final pulumi.Input<bool?>? override,

  /// API proxy revision number to deploy.
  required final pulumi.Input<int> revision,

  /// If true, enables sequenced rollout for safe traffic switching.
  final pulumi.Input<bool?>? sequencedRollout,

  /// Optional service account the deployed proxy runs as.
  final pulumi.Input<String?>? serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api': api,
      'deletionPolicy': ?deletionPolicy,
      'environment': environment,
      'orgId': orgId,
      'override': ?override,
      'revision': revision,
      'sequencedRollout': ?sequencedRollout,
      'serviceAccount': ?serviceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeInput(map['api'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      override: pulumi.decodeOptionalInput(map['override'], pulumi.decodeBool),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
      sequencedRollout: pulumi.decodeOptionalInput(
        map['sequencedRollout'],
        pulumi.decodeBool,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
