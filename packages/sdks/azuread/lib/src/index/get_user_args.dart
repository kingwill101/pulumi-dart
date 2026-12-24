// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_user_get_user_args_doc}
/// Arguments for getUser.
/// {@endtemplate}
/// {@macro pulumi_index_get_user_get_user_args_doc}
class const GetUserArgs({
  /// The employee identifier assigned to the user by the organisation.
  final pulumi.Input<String?>? employeeId,

  /// The SMTP address for the user.
  final pulumi.Input<String?>? mail,

  /// The email alias of the user.
  final pulumi.Input<String?>? mailNickname,

  /// The object ID of the user.
  final pulumi.Input<String?>? objectId,

  /// The user principal name (UPN) of the user.
  ///
  /// &gt; One of `userPrincipalName`, `objectId`, `mail`, `mailNickname` or `employeeId` must be specified.
  final pulumi.Input<String?>? userPrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'employeeId': ?employeeId,
      'mail': ?mail,
      'mailNickname': ?mailNickname,
      'objectId': ?objectId,
      'userPrincipalName': ?userPrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      employeeId: pulumi.decodeOptionalInput(
        map['employeeId'],
        pulumi.decodeString,
      ),
      mail: pulumi.decodeOptionalInput(map['mail'], pulumi.decodeString),
      mailNickname: pulumi.decodeOptionalInput(
        map['mailNickname'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      userPrincipalName: pulumi.decodeOptionalInput(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}
