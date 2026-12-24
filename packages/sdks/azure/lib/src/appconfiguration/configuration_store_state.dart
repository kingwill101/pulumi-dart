// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_store_encryption.dart';
import 'configuration_store_identity.dart';
import 'configuration_store_primary_read_key.dart';
import 'configuration_store_primary_write_key.dart';
import 'configuration_store_replica.dart';
import 'configuration_store_secondary_read_key.dart';
import 'configuration_store_secondary_write_key.dart';

/// Input properties used for looking up and filtering ConfigurationStore resources.
class const ConfigurationStoreState({
  /// The data plane proxy authentication mode. Possible values are `Local` and `Pass-through`. Defaults to `Local`.
  final pulumi.Input<String?>? dataPlaneProxyAuthenticationMode,

  /// Whether data plane proxy private link delegation is enabled. Defaults to `false`.
  ///
  /// &gt; **Note:** `dataPlaneProxyPrivateLinkDelegationEnabled` cannot be set to `true` when `dataPlaneProxyAuthenticationMode` is set to `Local`.
  final pulumi.Input<bool?>? dataPlaneProxyPrivateLinkDelegationEnabled,

  /// An `encryption` block as defined below.
  final pulumi.Input<ConfigurationStoreEncryption?>? encryption,

  /// The URL of the App Configuration Replica.
  final pulumi.Input<String?>? endpoint,

  /// An `identity` block as defined below.
  final pulumi.Input<ConfigurationStoreIdentity?>? identity,

  /// Whether local authentication methods is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the App Configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `primaryReadKey` block as defined below containing the primary read access key.
  final pulumi.Input<List<ConfigurationStorePrimaryReadKey>?>? primaryReadKeys,

  /// A `primaryWriteKey` block as defined below containing the primary write access key.
  final pulumi.Input<List<ConfigurationStorePrimaryWriteKey>?>?
  primaryWriteKeys,

  /// The Public Network Access setting of the App Configuration. Possible values are `Enabled` and `Disabled`.
  ///
  /// &gt; **Note:** If `publicNetworkAccess` is not specified, the App Configuration will be created as  `Automatic`. However, once a different value is defined, can not be set again as automatic.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// Whether Purge Protection is enabled. This field only works for `standard` sku. Defaults to `false`.
  ///
  /// &gt; **Note:** Once Purge Protection has been enabled it's not possible to disable it. Deleting the App Configuration with Purge Protection enabled will schedule the App Configuration to be deleted (which will happen by Azure in the configured number of days).
  final pulumi.Input<bool?>? purgeProtectionEnabled,

  /// One or more `replica` blocks as defined below.
  final pulumi.Input<List<ConfigurationStoreReplica>?>? replicas,

  /// The name of the resource group in which to create the App Configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `secondaryReadKey` block as defined below containing the secondary read access key.
  final pulumi.Input<List<ConfigurationStoreSecondaryReadKey>?>?
  secondaryReadKeys,

  /// A `secondaryWriteKey` block as defined below containing the secondary write access key.
  final pulumi.Input<List<ConfigurationStoreSecondaryWriteKey>?>?
  secondaryWriteKeys,

  /// The SKU name of the App Configuration. Possible values are `free`, `developer`, `standard` and `premium`. Defaults to `free`.
  ///
  /// &gt; **Note:** Azure does not support downgrading `sku` to a lower tier, except from `premium` to `standard`. Downgrading will force a new resource to be created.
  final pulumi.Input<String?>? sku,

  /// The number of days that items should be retained for once soft-deleted. This field only works for `standard` sku. This value can be between `1` and `7` days. Defaults to `7`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** If Purge Protection is enabled, this field can only be configured one time and cannot be updated.
  final pulumi.Input<int?>? softDeleteRetentionDays,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPlaneProxyAuthenticationMode': ?dataPlaneProxyAuthenticationMode,
      'dataPlaneProxyPrivateLinkDelegationEnabled':
          ?dataPlaneProxyPrivateLinkDelegationEnabled,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationStoreEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationStoreIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'name': ?name,
      'primaryReadKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationStorePrimaryReadKey>,
            List<Map<String, dynamic>>
          >(
            primaryReadKeys,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationStorePrimaryReadKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryWriteKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationStorePrimaryWriteKey>,
            List<Map<String, dynamic>>
          >(
            primaryWriteKeys,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationStorePrimaryWriteKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccess': ?publicNetworkAccess,
      'purgeProtectionEnabled': ?purgeProtectionEnabled,
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationStoreReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationStoreReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': ?resourceGroupName,
      'secondaryReadKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationStoreSecondaryReadKey>,
            List<Map<String, dynamic>>
          >(
            secondaryReadKeys,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationStoreSecondaryReadKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondaryWriteKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationStoreSecondaryWriteKey>,
            List<Map<String, dynamic>>
          >(
            secondaryWriteKeys,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationStoreSecondaryWriteKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sku': ?sku,
      'softDeleteRetentionDays': ?softDeleteRetentionDays,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPlaneProxyAuthenticationMode: pulumi.decodeOptionalInput(
        map['dataPlaneProxyAuthenticationMode'],
        pulumi.decodeString,
      ),
      dataPlaneProxyPrivateLinkDelegationEnabled: pulumi.decodeOptionalInput(
        map['dataPlaneProxyPrivateLinkDelegationEnabled'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        ConfigurationStoreEncryption.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ConfigurationStoreIdentity.fromMap,
      ),
      localAuthEnabled: pulumi.decodeOptionalInput(
        map['localAuthEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryReadKeys: pulumi.decodeOptionalInput(
        map['primaryReadKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationStorePrimaryReadKey.fromMap,
        ),
      ),
      primaryWriteKeys: pulumi.decodeOptionalInput(
        map['primaryWriteKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationStorePrimaryWriteKey.fromMap,
        ),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      purgeProtectionEnabled: pulumi.decodeOptionalInput(
        map['purgeProtectionEnabled'],
        pulumi.decodeBool,
      ),
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationStoreReplica.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryReadKeys: pulumi.decodeOptionalInput(
        map['secondaryReadKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationStoreSecondaryReadKey.fromMap,
        ),
      ),
      secondaryWriteKeys: pulumi.decodeOptionalInput(
        map['secondaryWriteKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationStoreSecondaryWriteKey.fromMap,
        ),
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      softDeleteRetentionDays: pulumi.decodeOptionalInput(
        map['softDeleteRetentionDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
