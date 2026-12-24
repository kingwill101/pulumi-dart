// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_user_user_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_user_user_args_doc}
class const UserArgs({
  /// The name of the API Management Service in which the User should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The kind of confirmation email which will be sent to this user. Possible values are `invite` and `signup`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? confirmation,

  /// The email address associated with this user.
  required final pulumi.Input<String> email,

  /// The first name for this user.
  required final pulumi.Input<String> firstName,

  /// The last name for this user.
  required final pulumi.Input<String> lastName,

  /// A note about this user.
  final pulumi.Input<String?>? note,

  /// The password associated with this user.
  final pulumi.Input<String?>? password,

  /// The name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The state of this user. Possible values are `active`, `blocked` and `pending`.
  ///
  /// &gt; **Note:** the State can be changed from Pending &gt; Active/Blocked but not from Active/Blocked &gt; Pending.
  final pulumi.Input<String?>? state,

  /// The Identifier for this User, which must be unique within the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'confirmation': ?confirmation,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'note': ?note,
      'password': ?password,
      'resourceGroupName': resourceGroupName,
      'state': ?state,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      confirmation: pulumi.decodeOptionalInput(
        map['confirmation'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      note: pulumi.decodeOptionalInput(map['note'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
