// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_endpoints_get_service_consumers_iam_policy_get_service_consumers_iam_policy_args_doc}
/// Arguments for getServiceConsumersIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_endpoints_get_service_consumers_iam_policy_get_service_consumers_iam_policy_args_doc}
class const GetServiceConsumersIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> consumerProject,

  /// The name of the service. Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerProject': consumerProject,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerProject: pulumi.decodeInput(
        map['consumerProject'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
