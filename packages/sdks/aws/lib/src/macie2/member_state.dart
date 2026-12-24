// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Member resources.
class const MemberState({
  /// AWS account ID for the account.
  final pulumi.Input<String?>? accountId,

  /// AWS account ID for the administrator account.
  final pulumi.Input<String?>? administratorAccountId,

  /// ARN of the account.
  final pulumi.Input<String?>? arn,

  /// Email address for the account.
  final pulumi.Input<String?>? email,

  /// Whether to send an email notification to the root user of each account that the invitation will be sent to. This notification is in addition to an alert that the root user receives in AWS Personal Health Dashboard. To send an email notification to the root user of each account, set this value to `true`.
  final pulumi.Input<bool?>? invitationDisableEmailNotification,

  /// Custom message to include in the invitation. Amazon Macie adds this message to the standard content that it sends for an invitation.
  final pulumi.Input<String?>? invitationMessage,

  /// Whether to send an invitation to a member.
  final pulumi.Input<bool?>? invite,

  /// Date and time, in UTC and extended RFC 3339 format, when an Amazon Macie membership invitation was last sent to the account. This value is null if a Macie invitation hasn't been sent to the account.
  final pulumi.Input<String?>? invitedAt,

  /// AWS account ID for the master account.
  final pulumi.Input<String?>? masterAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current status of the relationship between the account and the administrator account.
  final pulumi.Input<String?>? relationshipStatus,

  /// Status for the account. To enable Amazon Macie and start all Macie activities for the account, set this value to `ENABLED`. Valid values are `ENABLED` or `PAUSED`.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Date and time, in UTC and extended RFC 3339 format, of the most recent change to the status of the relationship between the account and the administrator account.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'administratorAccountId': ?administratorAccountId,
      'arn': ?arn,
      'email': ?email,
      'invitationDisableEmailNotification': ?invitationDisableEmailNotification,
      'invitationMessage': ?invitationMessage,
      'invite': ?invite,
      'invitedAt': ?invitedAt,
      'masterAccountId': ?masterAccountId,
      'region': ?region,
      'relationshipStatus': ?relationshipStatus,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      administratorAccountId: pulumi.decodeOptionalInput(
        map['administratorAccountId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      invitationDisableEmailNotification: pulumi.decodeOptionalInput(
        map['invitationDisableEmailNotification'],
        pulumi.decodeBool,
      ),
      invitationMessage: pulumi.decodeOptionalInput(
        map['invitationMessage'],
        pulumi.decodeString,
      ),
      invite: pulumi.decodeOptionalInput(map['invite'], pulumi.decodeBool),
      invitedAt: pulumi.decodeOptionalInput(
        map['invitedAt'],
        pulumi.decodeString,
      ),
      masterAccountId: pulumi.decodeOptionalInput(
        map['masterAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      relationshipStatus: pulumi.decodeOptionalInput(
        map['relationshipStatus'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
