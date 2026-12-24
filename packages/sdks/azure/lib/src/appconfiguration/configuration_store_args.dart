// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_store_encryption.dart';
import 'configuration_store_identity.dart';
import 'configuration_store_replica.dart';

/// {@template pulumi_appconfiguration_configuration_store_configuration_store_args_doc}
/// The set of arguments for ConfigurationStore.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_configuration_store_configuration_store_args_doc}
class const ConfigurationStoreArgs({
  /// The data plane proxy authentication mode. Possible values are `Local` and `Pass-through`. Defaults to `Local`.
  final pulumi.Input<String?>? dataPlaneProxyAuthenticationMode,

  /// Whether data plane proxy private link delegation is enabled. Defaults to `false`.
  ///
  /// &gt; **Note:** `dataPlaneProxyPrivateLinkDelegationEnabled` cannot be set to `true` when `dataPlaneProxyAuthenticationMode` is set to `Local`.
  final pulumi.Input<bool?>? dataPlaneProxyPrivateLinkDelegationEnabled,

  /// An `encryption` block as defined below.
  final pulumi.Input<ConfigurationStoreEncryption?>? encryption,

  /// An `identity` block as defined below.
  final pulumi.Input<ConfigurationStoreIdentity?>? identity,

  /// Whether local authentication methods is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the App Configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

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
  required final pulumi.Input<String> resourceGroupName,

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
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationStoreIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'name': ?name,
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
      'resourceGroupName': resourceGroupName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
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
