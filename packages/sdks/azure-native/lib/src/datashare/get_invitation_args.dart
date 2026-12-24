// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_get_invitation_args_doc}
/// Arguments for getInvitation.
/// {@endtemplate}
/// {@macro pulumi_datashare_get_invitation_args_doc}
class const GetInvitationArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The name of the invitation.
  required final pulumi.Input<String> invitationName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share.
  required final pulumi.Input<String> shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'invitationName': invitationName,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      invitationName: pulumi.decodeInput(
        map['invitationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
    );
  }
}
