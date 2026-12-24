// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_active_directory_config_args_doc}
/// Arguments for getActiveDirectoryConfig.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_active_directory_config_args_doc}
class const GetActiveDirectoryConfigArgs({
  /// The name of the ActiveDirectoryConfig
  required final pulumi.Input<String> activeDirectoryConfigName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConfigName': activeDirectoryConfigName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConfigName: pulumi.decodeInput(
        map['activeDirectoryConfigName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
