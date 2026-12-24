// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_get_web_backend_service_iam_policy_get_web_backend_service_iam_policy_args_doc}
/// Arguments for getWebBackendServiceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_iap_get_web_backend_service_iam_policy_get_web_backend_service_iam_policy_args_doc}
class const GetWebBackendServiceIamPolicyArgs({
  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> webBackendService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'webBackendService': webBackendService,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      webBackendService: pulumi.decodeInput(
        map['webBackendService'],
        pulumi.decodeString,
      ),
    );
  }
}
