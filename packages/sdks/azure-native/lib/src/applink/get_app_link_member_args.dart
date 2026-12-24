// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applink_get_app_link_member_args_doc}
/// Arguments for getAppLinkMember.
/// {@endtemplate}
/// {@macro pulumi_applink_get_app_link_member_args_doc}
class const GetAppLinkMemberArgs({
  /// The name of the AppLinkMember
  required final pulumi.Input<String> appLinkMemberName,

  /// The name of the AppLink
  required final pulumi.Input<String> appLinkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLinkMemberName': appLinkMemberName,
      'appLinkName': appLinkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLinkMemberName: pulumi.decodeInput(
        map['appLinkMemberName'],
        pulumi.decodeString,
      ),
      appLinkName: pulumi.decodeInput(map['appLinkName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
