// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicemanagement_v1_get_service_iam_policy_args_doc}
/// Arguments for getServiceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_servicemanagement_v1_get_service_iam_policy_args_doc}
class const GetServiceIamPolicyArgs({
  required final pulumi.Input<String> serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceId': serviceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
    );
  }
}
