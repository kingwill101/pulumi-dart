// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloud9_environment_membership_environment_membership_args_doc}
/// The set of arguments for EnvironmentMembership.
/// {@endtemplate}
/// {@macro pulumi_cloud9_environment_membership_environment_membership_args_doc}
class const EnvironmentMembershipArgs({
  /// The ID of the environment that contains the environment member you want to add.
  required final pulumi.Input<String> environmentId,

  /// The type of environment member permissions you want to associate with this environment member. Allowed values are `read-only` and `read-write` .
  required final pulumi.Input<String> permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the environment member you want to add.
  required final pulumi.Input<String> userArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'permissions': permissions,
      'region': ?region,
      'userArn': userArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userArn: pulumi.decodeInput(map['userArn'], pulumi.decodeString),
    );
  }
}
