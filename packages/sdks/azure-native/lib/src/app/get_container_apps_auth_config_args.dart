// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_container_apps_auth_config_args_doc}
/// Arguments for getContainerAppsAuthConfig.
/// {@endtemplate}
/// {@macro pulumi_app_get_container_apps_auth_config_args_doc}
class const GetContainerAppsAuthConfigArgs({
  /// Name of the Container App AuthConfig.
  required final pulumi.Input<String> authConfigName,

  /// Name of the Container App.
  required final pulumi.Input<String> containerAppName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfigName': authConfigName,
      'containerAppName': containerAppName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfigName: pulumi.decodeInput(
        map['authConfigName'],
        pulumi.decodeString,
      ),
      containerAppName: pulumi.decodeInput(
        map['containerAppName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
