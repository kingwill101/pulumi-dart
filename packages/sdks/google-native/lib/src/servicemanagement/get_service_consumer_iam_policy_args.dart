// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicemanagement_v1_get_service_consumer_iam_policy_args_doc}
/// Arguments for getServiceConsumerIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_servicemanagement_v1_get_service_consumer_iam_policy_args_doc}
class const GetServiceConsumerIamPolicyArgs({
  required final pulumi.Input<String> consumerId,
  required final pulumi.Input<String> serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'consumerId': consumerId, 'serviceId': serviceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerId: pulumi.decodeInput(map['consumerId'], pulumi.decodeString),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
    );
  }
}
