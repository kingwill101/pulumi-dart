// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_configuration_store_encryption.dart';
import 'get_configuration_store_identity.dart';
import 'get_configuration_store_primary_read_key.dart';
import 'get_configuration_store_primary_write_key.dart';
import 'get_configuration_store_replica.dart';
import 'get_configuration_store_secondary_read_key.dart';
import 'get_configuration_store_secondary_write_key.dart';

/// Result data returned by getConfigurationStore.
class const GetConfigurationStoreResult({
  /// The data plane proxy authentication mode.
  final String? dataPlaneProxyAuthenticationMode,

  /// Whether data plane proxy private link delegation is enabled.
  final bool? dataPlaneProxyPrivateLinkDelegationEnabled,

  /// An `encryption` block as defined below.
  final List<GetConfigurationStoreEncryption>? encryptions,

  /// The URL of the App Configuration Replica.
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetConfigurationStoreIdentity>? identities,

  /// Whether local authentication methods are enabled.
  final bool? localAuthEnabled,

  /// The supported Azure location where the App Configuration Replica exists.
  final String? location,

  /// The name of the App Configuration Replica.
  final String? name,

  /// A `primaryReadKey` block as defined below containing the primary read access key.
  final List<GetConfigurationStorePrimaryReadKey>? primaryReadKeys,

  /// A `primaryWriteKey` block as defined below containing the primary write access key.
  final List<GetConfigurationStorePrimaryWriteKey>? primaryWriteKeys,

  /// The Public Network Access setting of this App Configuration.
  final String? publicNetworkAccess,
  final bool? publicNetworkAccessEnabled,

  /// Whether Purge Protection is enabled.
  final bool? purgeProtectionEnabled,

  /// One or more `replica` blocks as defined below.
  final List<GetConfigurationStoreReplica>? replicas,
  final String? resourceGroupName,

  /// A `secondaryReadKey` block as defined below containing the secondary read access key.
  final List<GetConfigurationStoreSecondaryReadKey>? secondaryReadKeys,

  /// A `secondaryWriteKey` block as defined below containing the secondary write access key.
  final List<GetConfigurationStoreSecondaryWriteKey>? secondaryWriteKeys,

  /// The name of the SKU used for this App Configuration.
  final String? sku,

  /// The number of days that items should be retained for once soft-deleted.
  final int? softDeleteRetentionDays,

  /// A mapping of tags assigned to the App Configuration.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPlaneProxyAuthenticationMode': ?dataPlaneProxyAuthenticationMode,
      'dataPlaneProxyPrivateLinkDelegationEnabled':
          ?dataPlaneProxyPrivateLinkDelegationEnabled,
      'encryptions': ?switch (encryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationStoreEncryption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'endpoint': ?endpoint,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationStoreIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'name': ?name,
      'primaryReadKeys': ?switch (primaryReadKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationStorePrimaryReadKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'primaryWriteKeys': ?switch (primaryWriteKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationStorePrimaryWriteKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'publicNetworkAccess': ?publicNetworkAccess,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'purgeProtectionEnabled': ?purgeProtectionEnabled,
      'replicas': ?switch (replicas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationStoreReplica,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'secondaryReadKeys': ?switch (secondaryReadKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationStoreSecondaryReadKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'secondaryWriteKeys': ?switch (secondaryWriteKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationStoreSecondaryWriteKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sku': ?sku,
      'softDeleteRetentionDays': ?softDeleteRetentionDays,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPlaneProxyAuthenticationMode: pulumi.decodeOptional(
        map['dataPlaneProxyAuthenticationMode'],
        pulumi.decodeString,
      ),
      dataPlaneProxyPrivateLinkDelegationEnabled: pulumi.decodeOptional(
        map['dataPlaneProxyPrivateLinkDelegationEnabled'],
        pulumi.decodeBool,
      ),
      encryptions: pulumi.decodeOptional(
        map['encryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationStoreEncryption.fromMap,
        ),
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationStoreIdentity.fromMap,
        ),
      ),
      localAuthEnabled: pulumi.decodeOptional(
        map['localAuthEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryReadKeys: pulumi.decodeOptional(
        map['primaryReadKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationStorePrimaryReadKey.fromMap,
        ),
      ),
      primaryWriteKeys: pulumi.decodeOptional(
        map['primaryWriteKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationStorePrimaryWriteKey.fromMap,
        ),
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      purgeProtectionEnabled: pulumi.decodeOptional(
        map['purgeProtectionEnabled'],
        pulumi.decodeBool,
      ),
      replicas: pulumi.decodeOptional(
        map['replicas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationStoreReplica.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryReadKeys: pulumi.decodeOptional(
        map['secondaryReadKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationStoreSecondaryReadKey.fromMap,
        ),
      ),
      secondaryWriteKeys: pulumi.decodeOptional(
        map['secondaryWriteKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationStoreSecondaryWriteKey.fromMap,
        ),
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      softDeleteRetentionDays: pulumi.decodeOptional(
        map['softDeleteRetentionDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
