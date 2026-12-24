// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUsersUser({
  /// Whether the account is enabled.
  required final pulumi.Input<bool> accountEnabled,

  /// The display name of the user.
  required final pulumi.Input<String> displayName,

  /// The employee identifier assigned to the user by the organisation.
  required final pulumi.Input<String> employeeId,

  /// The SMTP email address of the user.
  required final pulumi.Input<String> mail,

  /// The email alias of the user.
  required final pulumi.Input<String> mailNickname,

  /// The object ID of the user.
  required final pulumi.Input<String> objectId,

  /// The value used to associate an on-premises Active Directory user account with their Azure AD user object.
  required final pulumi.Input<String> onpremisesImmutableId,

  /// The on-premise SAM account name of the user.
  required final pulumi.Input<String> onpremisesSamAccountName,

  /// The on-premise user principal name of the user.
  required final pulumi.Input<String> onpremisesUserPrincipalName,

  /// The usage location of the user.
  required final pulumi.Input<String> usageLocation,

  /// The user principal name (UPN) of the user.
  required final pulumi.Input<String> userPrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountEnabled': accountEnabled,
      'displayName': displayName,
      'employeeId': employeeId,
      'mail': mail,
      'mailNickname': mailNickname,
      'objectId': objectId,
      'onpremisesImmutableId': onpremisesImmutableId,
      'onpremisesSamAccountName': onpremisesSamAccountName,
      'onpremisesUserPrincipalName': onpremisesUserPrincipalName,
      'usageLocation': usageLocation,
      'userPrincipalName': userPrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountEnabled: pulumi.decodeInput(
        map['accountEnabled'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      employeeId: pulumi.decodeInput(map['employeeId'], pulumi.decodeString),
      mail: pulumi.decodeInput(map['mail'], pulumi.decodeString),
      mailNickname: pulumi.decodeInput(
        map['mailNickname'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      onpremisesImmutableId: pulumi.decodeInput(
        map['onpremisesImmutableId'],
        pulumi.decodeString,
      ),
      onpremisesSamAccountName: pulumi.decodeInput(
        map['onpremisesSamAccountName'],
        pulumi.decodeString,
      ),
      onpremisesUserPrincipalName: pulumi.decodeInput(
        map['onpremisesUserPrincipalName'],
        pulumi.decodeString,
      ),
      usageLocation: pulumi.decodeInput(
        map['usageLocation'],
        pulumi.decodeString,
      ),
      userPrincipalName: pulumi.decodeInput(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}
