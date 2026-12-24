// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Member resources.
class const MemberState({
  /// AWS account ID for member account.
  final pulumi.Input<String?>? accountId,

  /// Detector ID of the GuardDuty account where you want to create member accounts.
  final pulumi.Input<String?>? detectorId,

  /// Boolean whether an email notification is sent to the accounts. Defaults to `false`.
  final pulumi.Input<bool?>? disableEmailNotification,

  /// Email address for member account.
  final pulumi.Input<String?>? email,

  /// Message for invitation.
  final pulumi.Input<String?>? invitationMessage,

  /// Boolean whether to invite the account to GuardDuty as a member. Defaults to `false`. To detect if an invitation needs to be (re-)sent, the this provider state value is `true` based on a `relationshipStatus` of `Disabled`, `Enabled`, `Invited`, or `EmailVerificationInProgress`.
  final pulumi.Input<bool?>? invite,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the relationship between the member account and its primary account. More information can be found in [Amazon GuardDuty API Reference](https://docs.aws.amazon.com/guardduty/latest/ug/get-members.html).
  final pulumi.Input<String?>? relationshipStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'detectorId': ?detectorId,
      'disableEmailNotification': ?disableEmailNotification,
      'email': ?email,
      'invitationMessage': ?invitationMessage,
      'invite': ?invite,
      'region': ?region,
      'relationshipStatus': ?relationshipStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      detectorId: pulumi.decodeOptionalInput(
        map['detectorId'],
        pulumi.decodeString,
      ),
      disableEmailNotification: pulumi.decodeOptionalInput(
        map['disableEmailNotification'],
        pulumi.decodeBool,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      invitationMessage: pulumi.decodeOptionalInput(
        map['invitationMessage'],
        pulumi.decodeString,
      ),
      invite: pulumi.decodeOptionalInput(map['invite'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      relationshipStatus: pulumi.decodeOptionalInput(
        map['relationshipStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
