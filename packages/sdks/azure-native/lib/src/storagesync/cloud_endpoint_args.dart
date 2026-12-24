// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagesync_cloud_endpoint_args_doc}
/// The set of arguments for CloudEndpoint.
/// {@endtemplate}
/// {@macro pulumi_storagesync_cloud_endpoint_args_doc}
class const CloudEndpointArgs({
  /// Azure file share name
  final pulumi.Input<String?>? azureFileShareName,

  /// Name of Cloud Endpoint object.
  final pulumi.Input<String?>? cloudEndpointName,

  /// Friendly Name
  final pulumi.Input<String?>? friendlyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Storage Account Resource Id
  final pulumi.Input<String?>? storageAccountResourceId,

  /// Storage Account Tenant Id
  final pulumi.Input<String?>? storageAccountTenantId,

  /// Name of Storage Sync Service resource.
  required final pulumi.Input<String> storageSyncServiceName,

  /// Name of Sync Group resource.
  required final pulumi.Input<String> syncGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFileShareName': ?azureFileShareName,
      'cloudEndpointName': ?cloudEndpointName,
      'friendlyName': ?friendlyName,
      'resourceGroupName': resourceGroupName,
      'storageAccountResourceId': ?storageAccountResourceId,
      'storageAccountTenantId': ?storageAccountTenantId,
      'storageSyncServiceName': storageSyncServiceName,
      'syncGroupName': syncGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFileShareName: pulumi.decodeOptionalInput(
        map['azureFileShareName'],
        pulumi.decodeString,
      ),
      cloudEndpointName: pulumi.decodeOptionalInput(
        map['cloudEndpointName'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
      storageAccountTenantId: pulumi.decodeOptionalInput(
        map['storageAccountTenantId'],
        pulumi.decodeString,
      ),
      storageSyncServiceName: pulumi.decodeInput(
        map['storageSyncServiceName'],
        pulumi.decodeString,
      ),
      syncGroupName: pulumi.decodeInput(
        map['syncGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
