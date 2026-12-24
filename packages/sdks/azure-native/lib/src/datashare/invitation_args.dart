// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_invitation_args_doc}
/// The set of arguments for Invitation.
/// {@endtemplate}
/// {@macro pulumi_datashare_invitation_args_doc}
class const InvitationArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The expiration date for the invitation and share subscription.
  final pulumi.Input<String?>? expirationDate,

  /// The name of the invitation.
  final pulumi.Input<String?>? invitationName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share to send the invitation for.
  required final pulumi.Input<String> shareName,

  /// The target Azure AD Id. Can't be combined with email.
  final pulumi.Input<String?>? targetActiveDirectoryId,

  /// The email the invitation is directed to.
  final pulumi.Input<String?>? targetEmail,

  /// The target user or application Id that invitation is being sent to.
  /// Must be specified along TargetActiveDirectoryId. This enables sending
  /// invitations to specific users or applications in an AD tenant.
  final pulumi.Input<String?>? targetObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'expirationDate': ?expirationDate,
      'invitationName': ?invitationName,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
      'targetActiveDirectoryId': ?targetActiveDirectoryId,
      'targetEmail': ?targetEmail,
      'targetObjectId': ?targetObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      invitationName: pulumi.decodeOptionalInput(
        map['invitationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      targetActiveDirectoryId: pulumi.decodeOptionalInput(
        map['targetActiveDirectoryId'],
        pulumi.decodeString,
      ),
      targetEmail: pulumi.decodeOptionalInput(
        map['targetEmail'],
        pulumi.decodeString,
      ),
      targetObjectId: pulumi.decodeOptionalInput(
        map['targetObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
