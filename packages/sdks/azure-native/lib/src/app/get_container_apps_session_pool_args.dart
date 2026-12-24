// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_container_apps_session_pool_args_doc}
/// Arguments for getContainerAppsSessionPool.
/// {@endtemplate}
/// {@macro pulumi_app_get_container_apps_session_pool_args_doc}
class const GetContainerAppsSessionPoolArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the session pool.
  required final pulumi.Input<String> sessionPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sessionPoolName': sessionPoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sessionPoolName: pulumi.decodeInput(
        map['sessionPoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
