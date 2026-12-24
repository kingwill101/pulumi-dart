// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_web_app_site_extension_args_doc}
/// Arguments for getWebAppSiteExtension.
/// {@endtemplate}
/// {@macro pulumi_web_get_web_app_site_extension_args_doc}
class const GetWebAppSiteExtensionArgs({
  /// Site name.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site extension name.
  required final pulumi.Input<String> siteExtensionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'siteExtensionId': siteExtensionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteExtensionId: pulumi.decodeInput(
        map['siteExtensionId'],
        pulumi.decodeString,
      ),
    );
  }
}
