// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connected_environment_storage_properties.dart';

/// {@template pulumi_app_connected_environments_storage_args_doc}
/// The set of arguments for ConnectedEnvironmentsStorage.
/// {@endtemplate}
/// {@macro pulumi_app_connected_environments_storage_args_doc}
class const ConnectedEnvironmentsStorageArgs({
  /// Name of the Environment.
  required final pulumi.Input<String> connectedEnvironmentName,

  /// Storage properties
  final pulumi.Input<ConnectedEnvironmentStorageProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the storage.
  final pulumi.Input<String?>? storageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedEnvironmentName': connectedEnvironmentName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectedEnvironmentStorageProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'storageName': ?storageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedEnvironmentName: pulumi.decodeInput(
        map['connectedEnvironmentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConnectedEnvironmentStorageProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageName: pulumi.decodeOptionalInput(
        map['storageName'],
        pulumi.decodeString,
      ),
    );
  }
}
