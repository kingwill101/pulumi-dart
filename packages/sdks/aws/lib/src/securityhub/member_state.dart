// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Member resources.
class const MemberState({
  /// The ID of the member AWS account.
  final pulumi.Input<String?>? accountId,

  /// The email of the member AWS account.
  final pulumi.Input<String?>? email,

  /// Boolean whether to invite the account to Security Hub as a member. Defaults to `false`.
  final pulumi.Input<bool?>? invite,

  /// The ID of the master Security Hub AWS account.
  final pulumi.Input<String?>? masterId,

  /// The status of the member account relationship.
  final pulumi.Input<String?>? memberStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'email': ?email,
      'invite': ?invite,
      'masterId': ?masterId,
      'memberStatus': ?memberStatus,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      invite: pulumi.decodeOptionalInput(map['invite'], pulumi.decodeBool),
      masterId: pulumi.decodeOptionalInput(
        map['masterId'],
        pulumi.decodeString,
      ),
      memberStatus: pulumi.decodeOptionalInput(
        map['memberStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
