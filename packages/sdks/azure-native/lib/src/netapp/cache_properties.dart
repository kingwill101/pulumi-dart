// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_properties_export_policy.dart';
import 'origin_cluster_information.dart';
import 'smb_settings.dart';

/// Cache resource properties
class const CacheProperties({
  /// The Azure Resource URI for a delegated cache subnet that will be used to allocate data IPs.
  required final pulumi.Input<String> cacheSubnetResourceId,

  /// Flag indicating whether a CIFS change notification is enabled for the cache.
  final pulumi.Input<dynamic>? cifsChangeNotifications,

  /// Source of key used to encrypt data in the cache. Applicable if NetApp account has encryption.keySource = 'Microsoft.KeyVault'. Possible values (case-insensitive) are: 'Microsoft.NetApp, Microsoft.KeyVault'
  required final pulumi.Input<dynamic> encryptionKeySource,

  /// Set of export policy rules
  final pulumi.Input<CachePropertiesExportPolicy?>? exportPolicy,

  /// The file path of the Cache.
  required final pulumi.Input<String> filepath,

  /// Flag indicating whether the global file lock is enabled for the cache.
  final pulumi.Input<dynamic>? globalFileLocking,

  /// Describe if a cache is Kerberos enabled.
  final pulumi.Input<dynamic>? kerberos,

  /// The resource ID of private endpoint for KeyVault. It must reside in the same VNET as the volume. Only applicable if encryptionKeySource = 'Microsoft.KeyVault'.
  final pulumi.Input<String?>? keyVaultPrivateEndpointResourceId,

  /// Specifies whether LDAP is enabled or not for flexcache volume.
  final pulumi.Input<dynamic>? ldap,

  /// Specifies the type of LDAP server for flexcache volume.
  final pulumi.Input<dynamic>? ldapServerType,

  /// Origin cluster information
  required final pulumi.Input<OriginClusterInformation>
  originClusterInformation,

  /// The Azure Resource URI for a delegated subnet that will be used for ANF Intercluster Interface IP addresses.
  required final pulumi.Input<String> peeringSubnetResourceId,

  /// Set of supported protocol types, which include NFSv3, NFSv4 and SMB protocol
  final pulumi.Input<List<dynamic>?>? protocolTypes,

  /// Maximum storage quota allowed for a file system in bytes. Valid values are in the range 50GiB to 1PiB. Values expressed in bytes as multiples of 1GiB.
  required final pulumi.Input<double> size,

  /// SMB information for the cache
  final pulumi.Input<SmbSettings?>? smbSettings,

  /// Maximum throughput in MiB/s that can be achieved by this cache volume and this will be accepted as input only for manual qosType cache
  final pulumi.Input<double?>? throughputMibps,

  /// Flag indicating whether writeback is enabled for the cache.
  final pulumi.Input<dynamic>? writeBack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheSubnetResourceId': cacheSubnetResourceId,
      'cifsChangeNotifications': ?cifsChangeNotifications,
      'encryptionKeySource': encryptionKeySource,
      'exportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CachePropertiesExportPolicy,
            Map<String, dynamic>
          >(exportPolicy, (value) => value.toMap()),
      'filepath': filepath,
      'globalFileLocking': ?globalFileLocking,
      'kerberos': ?kerberos,
      'keyVaultPrivateEndpointResourceId': ?keyVaultPrivateEndpointResourceId,
      'ldap': ?ldap,
      'ldapServerType': ?ldapServerType,
      'originClusterInformation':
          pulumi.Input.mapInputValue<
            OriginClusterInformation,
            Map<String, dynamic>
          >(originClusterInformation, (value) => value.toMap()),
      'peeringSubnetResourceId': peeringSubnetResourceId,
      'protocolTypes': ?protocolTypes,
      'size': size,
      'smbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SmbSettings,
            Map<String, dynamic>
          >(smbSettings, (value) => value.toMap()),
      'throughputMibps': ?throughputMibps,
      'writeBack': ?writeBack,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheSubnetResourceId: pulumi.decodeInput(
        map['cacheSubnetResourceId'],
        pulumi.decodeString,
      ),
      cifsChangeNotifications: pulumi.decodeOptionalInput(
        map['cifsChangeNotifications'],
        (value) => value,
      ),
      encryptionKeySource: pulumi.decodeInput(
        map['encryptionKeySource'],
        (value) => value,
      ),
      exportPolicy: pulumi.decodeOptionalObjectInput(
        map['exportPolicy'],
        CachePropertiesExportPolicy.fromMap,
      ),
      filepath: pulumi.decodeInput(map['filepath'], pulumi.decodeString),
      globalFileLocking: pulumi.decodeOptionalInput(
        map['globalFileLocking'],
        (value) => value,
      ),
      kerberos: pulumi.decodeOptionalInput(map['kerberos'], (value) => value),
      keyVaultPrivateEndpointResourceId: pulumi.decodeOptionalInput(
        map['keyVaultPrivateEndpointResourceId'],
        pulumi.decodeString,
      ),
      ldap: pulumi.decodeOptionalInput(map['ldap'], (value) => value),
      ldapServerType: pulumi.decodeOptionalInput(
        map['ldapServerType'],
        (value) => value,
      ),
      originClusterInformation: pulumi.decodeObjectInput(
        map['originClusterInformation'],
        OriginClusterInformation.fromMap,
      ),
      peeringSubnetResourceId: pulumi.decodeInput(
        map['peeringSubnetResourceId'],
        pulumi.decodeString,
      ),
      protocolTypes: pulumi.decodeOptionalInput(
        map['protocolTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      smbSettings: pulumi.decodeOptionalObjectInput(
        map['smbSettings'],
        SmbSettings.fromMap,
      ),
      throughputMibps: pulumi.decodeOptionalInput(
        map['throughputMibps'],
        pulumi.decodeNumber,
      ),
      writeBack: pulumi.decodeOptionalInput(map['writeBack'], (value) => value),
    );
  }
}
