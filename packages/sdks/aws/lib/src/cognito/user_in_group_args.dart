// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognito_user_in_group_user_in_group_args_doc}
/// The set of arguments for UserInGroup.
/// {@endtemplate}
/// {@macro pulumi_cognito_user_in_group_user_in_group_args_doc}
class const UserInGroupArgs({
  /// The name of the group to which the user is to be added.
  required final pulumi.Input<String> groupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The user pool ID of the user and group.
  required final pulumi.Input<String> userPoolId,

  /// The username of the user to be added to the group.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'region': ?region,
      'userPoolId': userPoolId,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
