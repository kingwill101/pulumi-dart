// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_api_deployment_api_deployment_args_doc}
/// The set of arguments for ApiDeployment.
/// {@endtemplate}
/// {@macro pulumi_apigee_api_deployment_api_deployment_args_doc}
class const ApiDeploymentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The Apigee Environment associated with the Apigee API deployment.
  required final pulumi.Input<String> environment,

  /// The Apigee Organization associated with the Apigee API deployment.
  required final pulumi.Input<String> orgId,

  /// The Apigee API associated with the Apigee API deployment.
  required final pulumi.Input<String> proxyId,

  /// The revision of the API proxy to be deployed.
  required final pulumi.Input<String> revision,

  /// The Google Cloud IAM service account to use as the identity for the deployed proxy. The format must be `{ACCOUNT_ID}@{PROJECT}.iam.gserviceaccount.com`.
  final pulumi.Input<String?>? serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'environment': environment,
      'orgId': orgId,
      'proxyId': proxyId,
      'revision': revision,
      'serviceAccount': ?serviceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      proxyId: pulumi.decodeInput(map['proxyId'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
