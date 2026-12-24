// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_discovery_workspace_properties.dart';

/// {@template pulumi_storagediscovery_storage_discovery_workspace_args_doc}
/// The set of arguments for StorageDiscoveryWorkspace.
/// {@endtemplate}
/// {@macro pulumi_storagediscovery_storage_discovery_workspace_args_doc}
class const StorageDiscoveryWorkspaceArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<StorageDiscoveryWorkspaceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the StorageDiscoveryWorkspace
  final pulumi.Input<String?>? storageDiscoveryWorkspaceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            StorageDiscoveryWorkspaceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'storageDiscoveryWorkspaceName': ?storageDiscoveryWorkspaceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        StorageDiscoveryWorkspaceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageDiscoveryWorkspaceName: pulumi.decodeOptionalInput(
        map['storageDiscoveryWorkspaceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
