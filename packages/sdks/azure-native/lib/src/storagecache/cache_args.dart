// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_directory_settings.dart';
import 'cache_encryption_settings.dart';
import 'cache_identity.dart';
import 'cache_network_settings.dart';
import 'cache_security_settings.dart';
import 'cache_sku.dart';
import 'cache_upgrade_settings.dart';

/// {@template pulumi_storagecache_cache_args_doc}
/// The set of arguments for Cache.
/// {@endtemplate}
/// {@macro pulumi_storagecache_cache_args_doc}
class const CacheArgs({
  /// Name of cache. Length of name must not be greater than 80 and chars must be from the [-0-9a-zA-Z_] char class.
  final pulumi.Input<String?>? cacheName,

  /// The size of this Cache, in GB.
  final pulumi.Input<int?>? cacheSizeGB,

  /// Specifies Directory Services settings of the cache.
  final pulumi.Input<CacheDirectorySettings?>? directoryServicesSettings,

  /// Specifies encryption settings of the cache.
  final pulumi.Input<CacheEncryptionSettings?>? encryptionSettings,

  /// The identity of the cache, if configured.
  final pulumi.Input<CacheIdentity?>? identity,

  /// Region name string.
  final pulumi.Input<String?>? location,

  /// Specifies network settings of the cache.
  final pulumi.Input<CacheNetworkSettings?>? networkSettings,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies security settings of the cache.
  final pulumi.Input<CacheSecuritySettings?>? securitySettings,

  /// SKU for the cache.
  final pulumi.Input<CacheSku?>? sku,

  /// Subnet used for the cache.
  final pulumi.Input<String?>? subnet,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Upgrade settings of the cache.
  final pulumi.Input<CacheUpgradeSettings?>? upgradeSettings,

  /// Availability zones for resources. This field should only contain a single element in the array.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheName': ?cacheName,
      'cacheSizeGB': ?cacheSizeGB,
      'directoryServicesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CacheDirectorySettings,
            Map<String, dynamic>
          >(directoryServicesSettings, (value) => value.toMap()),
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CacheEncryptionSettings,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            CacheIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'networkSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CacheNetworkSettings,
            Map<String, dynamic>
          >(networkSettings, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            CacheSecuritySettings,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<CacheSku, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'subnet': ?subnet,
      'tags': ?tags,
      'upgradeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CacheUpgradeSettings,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheName: pulumi.decodeOptionalInput(
        map['cacheName'],
        pulumi.decodeString,
      ),
      cacheSizeGB: pulumi.decodeOptionalInput(
        map['cacheSizeGB'],
        pulumi.decodeInt,
      ),
      directoryServicesSettings: pulumi.decodeOptionalObjectInput(
        map['directoryServicesSettings'],
        CacheDirectorySettings.fromMap,
      ),
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        CacheEncryptionSettings.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        CacheIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkSettings: pulumi.decodeOptionalObjectInput(
        map['networkSettings'],
        CacheNetworkSettings.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        CacheSecuritySettings.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], CacheSku.fromMap),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradeSettings: pulumi.decodeOptionalObjectInput(
        map['upgradeSettings'],
        CacheUpgradeSettings.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
