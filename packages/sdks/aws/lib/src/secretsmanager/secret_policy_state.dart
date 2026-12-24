// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecretPolicy resources.
class const SecretPolicyState({
  /// Makes an optional API call to Zelkova to validate the Resource Policy to prevent broad access to your secret.
  final pulumi.Input<bool?>? blockPublicPolicy,

  /// Valid JSON document representing a [resource policy](https://docs.aws.amazon.com/secretsmanager/latest/userguide/auth-and-access_resource-based-policies.html). Unlike `aws.secretsmanager.Secret`, where `policy` can be set to `"{}"` to delete the policy, `"{}"` is not a valid policy since `policy` is required.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Secret ARN.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockPublicPolicy': ?blockPublicPolicy,
      'policy': ?policy,
      'region': ?region,
      'secretArn': ?secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockPublicPolicy: pulumi.decodeOptionalInput(
        map['blockPublicPolicy'],
        pulumi.decodeBool,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
