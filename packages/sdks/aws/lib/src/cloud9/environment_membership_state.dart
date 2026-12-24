// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EnvironmentMembership resources.
class const EnvironmentMembershipState({
  /// The ID of the environment that contains the environment member you want to add.
  final pulumi.Input<String?>? environmentId,

  /// The type of environment member permissions you want to associate with this environment member. Allowed values are `read-only` and `read-write` .
  final pulumi.Input<String?>? permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the environment member you want to add.
  final pulumi.Input<String?>? userArn,

  /// The user ID in AWS Identity and Access Management (AWS IAM) of the environment member.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': ?environmentId,
      'permissions': ?permissions,
      'region': ?region,
      'userArn': ?userArn,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userArn: pulumi.decodeOptionalInput(map['userArn'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
