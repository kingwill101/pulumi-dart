// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_detective_member_member_args_doc}
/// The set of arguments for Member.
/// {@endtemplate}
/// {@macro pulumi_detective_member_member_args_doc}
class const MemberArgs({
  /// AWS account ID for the account.
  required final pulumi.Input<String> accountId,

  /// If set to true, then the root user of the invited account will _not_ receive an email notification. This notification is in addition to an alert that the root user receives in AWS Personal Health Dashboard. By default, this is set to `false`.
  final pulumi.Input<bool?>? disableEmailNotification,

  /// Email address for the account.
  required final pulumi.Input<String> emailAddress,

  /// ARN of the behavior graph to invite the member accounts to contribute their data to.
  required final pulumi.Input<String> graphArn,

  /// A custom message to include in the invitation. Amazon Detective adds this message to the standard content that it sends for an invitation.
  final pulumi.Input<String?>? message,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'disableEmailNotification': ?disableEmailNotification,
      'emailAddress': emailAddress,
      'graphArn': graphArn,
      'message': ?message,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      disableEmailNotification: pulumi.decodeOptionalInput(
        map['disableEmailNotification'],
        pulumi.decodeBool,
      ),
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      graphArn: pulumi.decodeInput(map['graphArn'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
