// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_mount_target_properties_response.dart';
import 'cache_properties_export_policy_response.dart';
import 'origin_cluster_information_response.dart';
import 'smb_settings_response.dart';

/// Cache resource properties
class const CachePropertiesResponse({
  /// Actual throughput in MiB/s for auto qosType volumes calculated based on size and serviceLevel
  required final pulumi.Input<double> actualThroughputMibps,

  /// Azure NetApp Files Cache lifecycle management
  required final pulumi.Input<String> cacheState,

  /// The Azure Resource URI for a delegated cache subnet that will be used to allocate data IPs.
  required final pulumi.Input<String> cacheSubnetResourceId,

  /// Flag indicating whether a CIFS change notification is enabled for the cache.
  final pulumi.Input<String?>? cifsChangeNotifications,

  /// Specifies if the cache is encryption or not.
  required final pulumi.Input<String> encryption,

  /// Source of key used to encrypt data in the cache. Applicable if NetApp account has encryption.keySource = 'Microsoft.KeyVault'. Possible values (case-insensitive) are: 'Microsoft.NetApp, Microsoft.KeyVault'
  required final pulumi.Input<String> encryptionKeySource,

  /// Set of export policy rules
  final pulumi.Input<CachePropertiesExportPolicyResponse?>? exportPolicy,

  /// The file path of the Cache.
  required final pulumi.Input<String> filepath,

  /// Flag indicating whether the global file lock is enabled for the cache.
  final pulumi.Input<String?>? globalFileLocking,

  /// Describe if a cache is Kerberos enabled.
  final pulumi.Input<String?>? kerberos,

  /// The resource ID of private endpoint for KeyVault. It must reside in the same VNET as the volume. Only applicable if encryptionKeySource = 'Microsoft.KeyVault'.
  final pulumi.Input<String?>? keyVaultPrivateEndpointResourceId,

  /// Language supported for volume.
  required final pulumi.Input<String> language,

  /// Specifies whether LDAP is enabled or not for flexcache volume.
  final pulumi.Input<String?>? ldap,

  /// Specifies the type of LDAP server for flexcache volume.
  final pulumi.Input<String?>? ldapServerType,

  /// Maximum number of files allowed.
  required final pulumi.Input<double> maximumNumberOfFiles,

  /// List of mount targets that can be used to mount this cache
  required final pulumi.Input<List<CacheMountTargetPropertiesResponse>>
  mountTargets,

  /// Origin cluster information
  required final pulumi.Input<OriginClusterInformationResponse>
  originClusterInformation,

  /// The Azure Resource URI for a delegated subnet that will be used for ANF Intercluster Interface IP addresses.
  required final pulumi.Input<String> peeringSubnetResourceId,

  /// Set of supported protocol types, which include NFSv3, NFSv4 and SMB protocol
  final pulumi.Input<List<String>?>? protocolTypes,

  /// Azure lifecycle management
  required final pulumi.Input<String> provisioningState,

  /// Maximum storage quota allowed for a file system in bytes. Valid values are in the range 50GiB to 1PiB. Values expressed in bytes as multiples of 1GiB.
  required final pulumi.Input<double> size,

  /// SMB information for the cache
  final pulumi.Input<SmbSettingsResponse?>? smbSettings,

  /// Maximum throughput in MiB/s that can be achieved by this cache volume and this will be accepted as input only for manual qosType cache
  final pulumi.Input<double?>? throughputMibps,

  /// Flag indicating whether writeback is enabled for the cache.
  final pulumi.Input<String?>? writeBack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualThroughputMibps': actualThroughputMibps,
      'cacheState': cacheState,
      'cacheSubnetResourceId': cacheSubnetResourceId,
      'cifsChangeNotifications': ?cifsChangeNotifications,
      'encryption': encryption,
      'encryptionKeySource': encryptionKeySource,
      'exportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CachePropertiesExportPolicyResponse,
            Map<String, dynamic>
          >(exportPolicy, (value) => value.toMap()),
      'filepath': filepath,
      'globalFileLocking': ?globalFileLocking,
      'kerberos': ?kerberos,
      'keyVaultPrivateEndpointResourceId': ?keyVaultPrivateEndpointResourceId,
      'language': language,
      'ldap': ?ldap,
      'ldapServerType': ?ldapServerType,
      'maximumNumberOfFiles': maximumNumberOfFiles,
      'mountTargets':
          pulumi.Input.mapInputValue<
            List<CacheMountTargetPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            mountTargets,
            (value) =>
                pulumi.Input.encodeList<
                  CacheMountTargetPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originClusterInformation':
          pulumi.Input.mapInputValue<
            OriginClusterInformationResponse,
            Map<String, dynamic>
          >(originClusterInformation, (value) => value.toMap()),
      'peeringSubnetResourceId': peeringSubnetResourceId,
      'protocolTypes': ?protocolTypes,
      'provisioningState': provisioningState,
      'size': size,
      'smbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SmbSettingsResponse,
            Map<String, dynamic>
          >(smbSettings, (value) => value.toMap()),
      'throughputMibps': ?throughputMibps,
      'writeBack': ?writeBack,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualThroughputMibps: pulumi.decodeInput(
        map['actualThroughputMibps'],
        pulumi.decodeNumber,
      ),
      cacheState: pulumi.decodeInput(map['cacheState'], pulumi.decodeString),
      cacheSubnetResourceId: pulumi.decodeInput(
        map['cacheSubnetResourceId'],
        pulumi.decodeString,
      ),
      cifsChangeNotifications: pulumi.decodeOptionalInput(
        map['cifsChangeNotifications'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeInput(map['encryption'], pulumi.decodeString),
      encryptionKeySource: pulumi.decodeInput(
        map['encryptionKeySource'],
        pulumi.decodeString,
      ),
      exportPolicy: pulumi.decodeOptionalObjectInput(
        map['exportPolicy'],
        CachePropertiesExportPolicyResponse.fromMap,
      ),
      filepath: pulumi.decodeInput(map['filepath'], pulumi.decodeString),
      globalFileLocking: pulumi.decodeOptionalInput(
        map['globalFileLocking'],
        pulumi.decodeString,
      ),
      kerberos: pulumi.decodeOptionalInput(
        map['kerberos'],
        pulumi.decodeString,
      ),
      keyVaultPrivateEndpointResourceId: pulumi.decodeOptionalInput(
        map['keyVaultPrivateEndpointResourceId'],
        pulumi.decodeString,
      ),
      language: pulumi.decodeInput(map['language'], pulumi.decodeString),
      ldap: pulumi.decodeOptionalInput(map['ldap'], pulumi.decodeString),
      ldapServerType: pulumi.decodeOptionalInput(
        map['ldapServerType'],
        pulumi.decodeString,
      ),
      maximumNumberOfFiles: pulumi.decodeInput(
        map['maximumNumberOfFiles'],
        pulumi.decodeNumber,
      ),
      mountTargets: pulumi.decodeInput(
        map['mountTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          CacheMountTargetPropertiesResponse.fromMap,
        ),
      ),
      originClusterInformation: pulumi.decodeObjectInput(
        map['originClusterInformation'],
        OriginClusterInformationResponse.fromMap,
      ),
      peeringSubnetResourceId: pulumi.decodeInput(
        map['peeringSubnetResourceId'],
        pulumi.decodeString,
      ),
      protocolTypes: pulumi.decodeOptionalInput(
        map['protocolTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      smbSettings: pulumi.decodeOptionalObjectInput(
        map['smbSettings'],
        SmbSettingsResponse.fromMap,
      ),
      throughputMibps: pulumi.decodeOptionalInput(
        map['throughputMibps'],
        pulumi.decodeNumber,
      ),
      writeBack: pulumi.decodeOptionalInput(
        map['writeBack'],
        pulumi.decodeString,
      ),
    );
  }
}
