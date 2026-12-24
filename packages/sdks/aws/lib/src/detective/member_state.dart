// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Member resources.
class const MemberState({
  /// AWS account ID for the account.
  final pulumi.Input<String?>? accountId,

  /// AWS account ID for the administrator account.
  final pulumi.Input<String?>? administratorId,

  /// If set to true, then the root user of the invited account will _not_ receive an email notification. This notification is in addition to an alert that the root user receives in AWS Personal Health Dashboard. By default, this is set to `false`.
  final pulumi.Input<bool?>? disableEmailNotification,
  final pulumi.Input<String?>? disabledReason,

  /// Email address for the account.
  final pulumi.Input<String?>? emailAddress,

  /// ARN of the behavior graph to invite the member accounts to contribute their data to.
  final pulumi.Input<String?>? graphArn,

  /// Date and time, in UTC and extended RFC 3339 format, when an Amazon Detective membership invitation was last sent to the account.
  final pulumi.Input<String?>? invitedTime,

  /// A custom message to include in the invitation. Amazon Detective adds this message to the standard content that it sends for an invitation.
  final pulumi.Input<String?>? message,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current membership status of the member account.
  final pulumi.Input<String?>? status,

  /// Date and time, in UTC and extended RFC 3339 format, of the most recent change to the member account's status.
  final pulumi.Input<String?>? updatedTime,

  /// Data volume in bytes per day for the member account.
  final pulumi.Input<String?>? volumeUsageInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'administratorId': ?administratorId,
      'disableEmailNotification': ?disableEmailNotification,
      'disabledReason': ?disabledReason,
      'emailAddress': ?emailAddress,
      'graphArn': ?graphArn,
      'invitedTime': ?invitedTime,
      'message': ?message,
      'region': ?region,
      'status': ?status,
      'updatedTime': ?updatedTime,
      'volumeUsageInBytes': ?volumeUsageInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      administratorId: pulumi.decodeOptionalInput(
        map['administratorId'],
        pulumi.decodeString,
      ),
      disableEmailNotification: pulumi.decodeOptionalInput(
        map['disableEmailNotification'],
        pulumi.decodeBool,
      ),
      disabledReason: pulumi.decodeOptionalInput(
        map['disabledReason'],
        pulumi.decodeString,
      ),
      emailAddress: pulumi.decodeOptionalInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      graphArn: pulumi.decodeOptionalInput(
        map['graphArn'],
        pulumi.decodeString,
      ),
      invitedTime: pulumi.decodeOptionalInput(
        map['invitedTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedTime: pulumi.decodeOptionalInput(
        map['updatedTime'],
        pulumi.decodeString,
      ),
      volumeUsageInBytes: pulumi.decodeOptionalInput(
        map['volumeUsageInBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
