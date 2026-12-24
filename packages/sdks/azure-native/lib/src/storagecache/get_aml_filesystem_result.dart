// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_filesystem_client_info_response.dart';
import 'aml_filesystem_encryption_settings_response.dart';
import 'aml_filesystem_health_response.dart';
import 'aml_filesystem_identity_response.dart';
import 'aml_filesystem_response_hsm.dart';
import 'aml_filesystem_response_maintenance_window.dart';
import 'aml_filesystem_root_squash_settings_response.dart';
import 'sku_name_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAmlFilesystem.
class const GetAmlFilesystemResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Client information for the AML file system.
  final AmlFilesystemClientInfoResponse? clientInfo,

  /// Specifies encryption settings of the AML file system.
  final AmlFilesystemEncryptionSettingsResponse? encryptionSettings,

  /// Subnet used for managing the AML file system and for client-facing operations. This subnet should have at least a /24 subnet mask within the VNET's address space.
  final String? filesystemSubnet,

  /// Health of the AML file system.
  final AmlFilesystemHealthResponse? health,

  /// Hydration and archive settings and status
  final AmlFilesystemResponseHsm? hsm,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The managed identity used by the AML file system, if configured.
  final AmlFilesystemIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// Start time of a 30-minute weekly maintenance window.
  final AmlFilesystemResponseMaintenanceWindow? maintenanceWindow,

  /// The name of the resource
  final String? name,

  /// ARM provisioning state.
  final String? provisioningState,

  /// Specifies root squash settings of the AML file system.
  final AmlFilesystemRootSquashSettingsResponse? rootSquashSettings,

  /// SKU for the resource.
  final SkuNameResponse? sku,

  /// The size of the AML file system, in TiB. This might be rounded up.
  final double? storageCapacityTiB,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Throughput provisioned in MB per sec, calculated as storageCapacityTiB * per-unit storage throughput
  final int? throughputProvisionedMBps,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Availability zones for resources. This field should only contain a single element in the array.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clientInfo': ?clientInfo?.toMap(),
      'encryptionSettings': ?encryptionSettings?.toMap(),
      'filesystemSubnet': ?filesystemSubnet,
      'health': ?health?.toMap(),
      'hsm': ?hsm?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'maintenanceWindow': ?maintenanceWindow?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'rootSquashSettings': ?rootSquashSettings?.toMap(),
      'sku': ?sku?.toMap(),
      'storageCapacityTiB': ?storageCapacityTiB,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'throughputProvisionedMBps': ?throughputProvisionedMBps,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientInfo: pulumi.decodeNullableObject(
        map['clientInfo'],
        AmlFilesystemClientInfoResponse.fromMap,
      ),
      encryptionSettings: pulumi.decodeNullableObject(
        map['encryptionSettings'],
        AmlFilesystemEncryptionSettingsResponse.fromMap,
      ),
      filesystemSubnet: pulumi.decodeOptional(
        map['filesystemSubnet'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeNullableObject(
        map['health'],
        AmlFilesystemHealthResponse.fromMap,
      ),
      hsm: pulumi.decodeNullableObject(
        map['hsm'],
        AmlFilesystemResponseHsm.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        AmlFilesystemIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeNullableObject(
        map['maintenanceWindow'],
        AmlFilesystemResponseMaintenanceWindow.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rootSquashSettings: pulumi.decodeNullableObject(
        map['rootSquashSettings'],
        AmlFilesystemRootSquashSettingsResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuNameResponse.fromMap),
      storageCapacityTiB: pulumi.decodeOptional(
        map['storageCapacityTiB'],
        pulumi.decodeNumber,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputProvisionedMBps: pulumi.decodeOptional(
        map['throughputProvisionedMBps'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
