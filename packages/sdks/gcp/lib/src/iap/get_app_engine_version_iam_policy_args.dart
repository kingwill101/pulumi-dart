// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_get_app_engine_version_iam_policy_get_app_engine_version_iam_policy_args_doc}
/// Arguments for getAppEngineVersionIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_iap_get_app_engine_version_iam_policy_get_app_engine_version_iam_policy_args_doc}
class const GetAppEngineVersionIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> appId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Service id of the App Engine application Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> service,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'project': ?project,
      'service': service,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
