// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';

/// {@template pulumi_storagesync_storage_sync_service_args_doc}
/// The set of arguments for StorageSyncService.
/// {@endtemplate}
/// {@macro pulumi_storagesync_storage_sync_service_args_doc}
class const StorageSyncServiceArgs({
  /// managed identities for the Storage Sync to interact with other Azure services without maintaining any secrets or credentials in code.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Incoming Traffic Policy
  final pulumi.Input<dynamic>? incomingTrafficPolicy,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Storage Sync Service resource.
  final pulumi.Input<String?>? storageSyncServiceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Use Identity authorization when customer have finished setup RBAC permissions.
  final pulumi.Input<bool?>? useIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'incomingTrafficPolicy': ?incomingTrafficPolicy,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'storageSyncServiceName': ?storageSyncServiceName,
      'tags': ?tags,
      'useIdentity': ?useIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      incomingTrafficPolicy: pulumi.decodeOptionalInput(
        map['incomingTrafficPolicy'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageSyncServiceName: pulumi.decodeOptionalInput(
        map['storageSyncServiceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      useIdentity: pulumi.decodeOptionalInput(
        map['useIdentity'],
        pulumi.decodeBool,
      ),
    );
  }
}
