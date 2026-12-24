// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_static_web_app_get_static_web_app_args_doc}
/// Arguments for getStaticWebApp.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_static_web_app_get_static_web_app_args_doc}
class const GetStaticWebAppArgs({
  /// The name of this Static Web App.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Static Web App exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
