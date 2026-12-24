// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_directory_settings_response.dart';
import 'cache_encryption_settings_response.dart';
import 'cache_health_response.dart';
import 'cache_identity_response.dart';
import 'cache_network_settings_response.dart';
import 'cache_response_sku.dart';
import 'cache_security_settings_response.dart';
import 'cache_upgrade_settings_response.dart';
import 'cache_upgrade_status_response.dart';
import 'priming_job_response.dart';
import 'storage_target_space_allocation_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCache.
class const GetCacheResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The size of this Cache, in GB.
  final int? cacheSizeGB,

  /// Specifies Directory Services settings of the cache.
  final CacheDirectorySettingsResponse? directoryServicesSettings,

  /// Specifies encryption settings of the cache.
  final CacheEncryptionSettingsResponse? encryptionSettings,

  /// Health of the cache.
  final CacheHealthResponse? health,

  /// Resource ID of the cache.
  final String? id,

  /// The identity of the cache, if configured.
  final CacheIdentityResponse? identity,

  /// Region name string.
  final String? location,

  /// Array of IPv4 addresses that can be used by clients mounting this cache.
  final List<String>? mountAddresses,

  /// Name of cache.
  final String? name,

  /// Specifies network settings of the cache.
  final CacheNetworkSettingsResponse? networkSettings,

  /// Specifies the priming jobs defined in the cache.
  final List<PrimingJobResponse>? primingJobs,

  /// ARM provisioning state, see https://github.com/Azure/azure-resource-manager-rpc/blob/master/v1.0/Addendum.md#provisioningstate-property
  final String? provisioningState,

  /// Specifies security settings of the cache.
  final CacheSecuritySettingsResponse? securitySettings,

  /// SKU for the cache.
  final CacheResponseSku? sku,

  /// Specifies the space allocation percentage for each storage target in the cache.
  final List<StorageTargetSpaceAllocationResponse>? spaceAllocation,

  /// Subnet used for the cache.
  final String? subnet,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Type of the cache; Microsoft.StorageCache/Cache
  final String? type,

  /// Upgrade settings of the cache.
  final CacheUpgradeSettingsResponse? upgradeSettings,

  /// Upgrade status of the cache.
  final CacheUpgradeStatusResponse? upgradeStatus,

  /// Availability zones for resources. This field should only contain a single element in the array.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cacheSizeGB': ?cacheSizeGB,
      'directoryServicesSettings': ?directoryServicesSettings?.toMap(),
      'encryptionSettings': ?encryptionSettings?.toMap(),
      'health': ?health?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'mountAddresses': ?mountAddresses,
      'name': ?name,
      'networkSettings': ?networkSettings?.toMap(),
      'primingJobs': ?switch (primingJobs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PrimingJobResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisioningState': ?provisioningState,
      'securitySettings': ?securitySettings?.toMap(),
      'sku': ?sku?.toMap(),
      'spaceAllocation': ?switch (spaceAllocation) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StorageTargetSpaceAllocationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subnet': ?subnet,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'upgradeSettings': ?upgradeSettings?.toMap(),
      'upgradeStatus': ?upgradeStatus?.toMap(),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cacheSizeGB: pulumi.decodeOptional(map['cacheSizeGB'], pulumi.decodeInt),
      directoryServicesSettings: pulumi.decodeNullableObject(
        map['directoryServicesSettings'],
        CacheDirectorySettingsResponse.fromMap,
      ),
      encryptionSettings: pulumi.decodeNullableObject(
        map['encryptionSettings'],
        CacheEncryptionSettingsResponse.fromMap,
      ),
      health: pulumi.decodeNullableObject(
        map['health'],
        CacheHealthResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        CacheIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mountAddresses: pulumi.decodeOptional(
        map['mountAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSettings: pulumi.decodeNullableObject(
        map['networkSettings'],
        CacheNetworkSettingsResponse.fromMap,
      ),
      primingJobs: pulumi.decodeOptional(
        map['primingJobs'],
        (value) => pulumi.decodeObjectList(value, PrimingJobResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      securitySettings: pulumi.decodeNullableObject(
        map['securitySettings'],
        CacheSecuritySettingsResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], CacheResponseSku.fromMap),
      spaceAllocation: pulumi.decodeOptional(
        map['spaceAllocation'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageTargetSpaceAllocationResponse.fromMap,
        ),
      ),
      subnet: pulumi.decodeOptional(map['subnet'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      upgradeSettings: pulumi.decodeNullableObject(
        map['upgradeSettings'],
        CacheUpgradeSettingsResponse.fromMap,
      ),
      upgradeStatus: pulumi.decodeNullableObject(
        map['upgradeStatus'],
        CacheUpgradeStatusResponse.fromMap,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
