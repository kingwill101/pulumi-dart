// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccessPointPolicy resources.
class const AccessPointPolicyState({
  /// ARN of the access point that you want to associate with the specified policy.
  final pulumi.Input<String?>? accessPointArn,

  /// Whether this access point currently has a policy that allows public access.
  final pulumi.Input<bool?>? hasPublicAccessPolicy,

  /// Policy that you want to apply to the specified access point.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointArn': ?accessPointArn,
      'hasPublicAccessPolicy': ?hasPublicAccessPolicy,
      'policy': ?policy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointArn: pulumi.decodeOptionalInput(
        map['accessPointArn'],
        pulumi.decodeString,
      ),
      hasPublicAccessPolicy: pulumi.decodeOptionalInput(
        map['hasPublicAccessPolicy'],
        pulumi.decodeBool,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
