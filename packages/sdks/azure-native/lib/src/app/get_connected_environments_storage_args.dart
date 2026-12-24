// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_connected_environments_storage_args_doc}
/// Arguments for getConnectedEnvironmentsStorage.
/// {@endtemplate}
/// {@macro pulumi_app_get_connected_environments_storage_args_doc}
class const GetConnectedEnvironmentsStorageArgs({
  /// Name of the Environment.
  required final pulumi.Input<String> connectedEnvironmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the storage.
  required final pulumi.Input<String> storageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedEnvironmentName': connectedEnvironmentName,
      'resourceGroupName': resourceGroupName,
      'storageName': storageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedEnvironmentName: pulumi.decodeInput(
        map['connectedEnvironmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageName: pulumi.decodeInput(map['storageName'], pulumi.decodeString),
    );
  }
}
