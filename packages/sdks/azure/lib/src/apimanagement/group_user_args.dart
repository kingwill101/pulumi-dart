// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_group_user_group_user_args_doc}
/// The set of arguments for GroupUser.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_group_user_group_user_args_doc}
class const GroupUserArgs({
  /// The name of the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The Name of the API Management Group within the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> groupName,

  /// The name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the API Management User which should be assigned to this API Management Group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'groupName': groupName,
      'resourceGroupName': resourceGroupName,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
