// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invitation_message.dart';

/// Input properties used for looking up and filtering Invitation resources.
class const InvitationState({
  /// A `message` block as documented below, which configures the message being sent to the invited user. If this block is omitted, no message will be sent.
  final pulumi.Input<InvitationMessage?>? message,

  /// The URL the user can use to redeem their invitation.
  final pulumi.Input<String?>? redeemUrl,

  /// The URL that the user should be redirected to once the invitation is redeemed.
  final pulumi.Input<String?>? redirectUrl,

  /// The display name of the user being invited.
  final pulumi.Input<String?>? userDisplayName,

  /// The email address of the user being invited.
  final pulumi.Input<String?>? userEmailAddress,

  /// Object ID of the invited user.
  final pulumi.Input<String?>? userId,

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
      'redeemUrl': ?redeemUrl,
      'redirectUrl': ?redirectUrl,
      'userDisplayName': ?userDisplayName,
      'userEmailAddress': ?userEmailAddress,
      'userId': ?userId,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalObjectInput(
        map['message'],
        InvitationMessage.fromMap,
      ),
      redeemUrl: pulumi.decodeOptionalInput(
        map['redeemUrl'],
        pulumi.decodeString,
      ),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      userDisplayName: pulumi.decodeOptionalInput(
        map['userDisplayName'],
        pulumi.decodeString,
      ),
      userEmailAddress: pulumi.decodeOptionalInput(
        map['userEmailAddress'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      userType: pulumi.decodeOptionalInput(
        map['userType'],
        pulumi.decodeString,
      ),
    );
  }
}
