// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applink_get_app_link_args_doc}
/// Arguments for getAppLink.
/// {@endtemplate}
/// {@macro pulumi_applink_get_app_link_args_doc}
class const GetAppLinkArgs({
  /// The name of the AppLink
  required final pulumi.Input<String> appLinkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLinkName': appLinkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLinkName: pulumi.decodeInput(map['appLinkName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
