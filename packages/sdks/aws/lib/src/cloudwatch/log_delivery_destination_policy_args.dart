// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudwatch_log_delivery_destination_policy_log_delivery_destination_policy_args_doc}
/// The set of arguments for LogDeliveryDestinationPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_log_delivery_destination_policy_log_delivery_destination_policy_args_doc}
class const LogDeliveryDestinationPolicyArgs({
  /// The name of the delivery destination to assign this policy to.
  required final pulumi.Input<String> deliveryDestinationName,

  /// The contents of the policy.
  required final pulumi.Input<String> deliveryDestinationPolicy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryDestinationName': deliveryDestinationName,
      'deliveryDestinationPolicy': deliveryDestinationPolicy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryDestinationName: pulumi.decodeInput(
        map['deliveryDestinationName'],
        pulumi.decodeString,
      ),
      deliveryDestinationPolicy: pulumi.decodeInput(
        map['deliveryDestinationPolicy'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
