// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_labservices_get_user_args_doc}
/// Arguments for getUser.
/// {@endtemplate}
/// {@macro pulumi_labservices_get_user_args_doc}
class const GetUserArgs({
  /// The name of the lab that uniquely identifies it within containing lab plan. Used in resource URIs.
  required final pulumi.Input<String> labName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the user that uniquely identifies it within containing lab. Used in resource URIs.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labName': labName,
      'resourceGroupName': resourceGroupName,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
