// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupMembership resources.
class const GroupMembershipState({
  /// ARN of the group membership.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Name of the group in which the member will be added.
  final pulumi.Input<String?>? groupName,

  /// Name of the member to add to the group.
  final pulumi.Input<String?>? memberName,

  /// Namespace that you want the user to be a part of. Defaults to `default`.
  final pulumi.Input<String?>? namespace,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'groupName': ?groupName,
      'memberName': ?memberName,
      'namespace': ?namespace,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      memberName: pulumi.decodeOptionalInput(
        map['memberName'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
