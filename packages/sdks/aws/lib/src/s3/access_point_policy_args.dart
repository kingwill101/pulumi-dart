// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_control_access_point_policy_access_point_policy_args_doc}
/// The set of arguments for AccessPointPolicy.
/// {@endtemplate}
/// {@macro pulumi_s3_control_access_point_policy_access_point_policy_args_doc}
class const AccessPointPolicyArgs({
  /// ARN of the access point that you want to associate with the specified policy.
  required final pulumi.Input<String> accessPointArn,

  /// Policy that you want to apply to the specified access point.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointArn': accessPointArn,
      'policy': policy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointArn: pulumi.decodeInput(
        map['accessPointArn'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
