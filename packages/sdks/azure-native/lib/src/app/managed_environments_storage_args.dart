// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_environment_storage_properties.dart';

/// {@template pulumi_app_managed_environments_storage_args_doc}
/// The set of arguments for ManagedEnvironmentsStorage.
/// {@endtemplate}
/// {@macro pulumi_app_managed_environments_storage_args_doc}
class const ManagedEnvironmentsStorageArgs({
  /// Name of the Environment.
  required final pulumi.Input<String> environmentName,

  /// Storage properties
  final pulumi.Input<ManagedEnvironmentStorageProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the storage.
  final pulumi.Input<String?>? storageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedEnvironmentStorageProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'storageName': ?storageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagedEnvironmentStorageProperties.fromMap,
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
