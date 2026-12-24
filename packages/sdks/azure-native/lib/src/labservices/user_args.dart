// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_labservices_user_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_labservices_user_args_doc}
class const UserArgs({
  /// The amount of usage quota time the user gets in addition to the lab usage quota.
  final pulumi.Input<String?>? additionalUsageQuota,

  /// Email address of the user.
  required final pulumi.Input<String> email,

  /// The name of the lab that uniquely identifies it within containing lab plan. Used in resource URIs.
  required final pulumi.Input<String> labName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the user that uniquely identifies it within containing lab. Used in resource URIs.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalUsageQuota': ?additionalUsageQuota,
      'email': email,
      'labName': labName,
      'resourceGroupName': resourceGroupName,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalUsageQuota: pulumi.decodeOptionalInput(
        map['additionalUsageQuota'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
