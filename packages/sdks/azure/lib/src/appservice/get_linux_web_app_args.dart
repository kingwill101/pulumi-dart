// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_linux_web_app_get_linux_web_app_args_doc}
/// Arguments for getLinuxWebApp.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_linux_web_app_get_linux_web_app_args_doc}
class const GetLinuxWebAppArgs({
  /// The name of this Linux Web App.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Linux Web App exists.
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
