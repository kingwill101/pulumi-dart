// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invitation_message.dart';

/// {@template pulumi_index_invitation_invitation_args_doc}
/// The set of arguments for Invitation.
/// {@endtemplate}
/// {@macro pulumi_index_invitation_invitation_args_doc}
class const InvitationArgs({
  /// A `message` block as documented below, which configures the message being sent to the invited user. If this block is omitted, no message will be sent.
  final pulumi.Input<InvitationMessage?>? message,

  /// The URL that the user should be redirected to once the invitation is redeemed.
  required final pulumi.Input<String> redirectUrl,

  /// The display name of the user being invited.
  final pulumi.Input<String?>? userDisplayName,

  /// The email address of the user being invited.
  required final pulumi.Input<String> userEmailAddress,

  /// The user type of the user being invited. Must be one of `Guest` or `Member`. Only Global Administrators can invite users as members. Defaults to `Guest`.
  final pulumi.Input<String?>? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message':
          ?pulumi.Input.mapOptionalInputValue<
            InvitationMessage,
            Map<String, dynamic>
          >(message, (value) => value.toMap()),
      'redirectUrl': redirectUrl,
      'userDisplayName': ?userDisplayName,
      'userEmailAddress': userEmailAddress,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalObjectInput(
        map['message'],
        InvitationMessage.fromMap,
      ),
      redirectUrl: pulumi.decodeInput(map['redirectUrl'], pulumi.decodeString),
      userDisplayName: pulumi.decodeOptionalInput(
        map['userDisplayName'],
        pulumi.decodeString,
      ),
      userEmailAddress: pulumi.decodeInput(
        map['userEmailAddress'],
        pulumi.decodeString,
      ),
      userType: pulumi.decodeOptionalInput(
        map['userType'],
        pulumi.decodeString,
      ),
    );
  }
}
