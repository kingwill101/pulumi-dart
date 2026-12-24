// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_volume_data_protection_advanced_ransomware.dart';
import 'get_volume_data_protection_backup_policy.dart';
import 'get_volume_data_protection_replication.dart';

/// Result data returned by getVolume.
class const GetVolumeResult({
  /// The accept grow capacity pool for short term clone split property.
  final String? acceptGrowCapacityPoolForShortTermCloneSplit,
  final String? accountName,

  /// An Advanced Ransomware Protection (ARP) data protection block.
  final List<GetVolumeDataProtectionAdvancedRansomware>?
  dataProtectionAdvancedRansomwares,

  /// A data protecion backup policy block
  final List<GetVolumeDataProtectionBackupPolicy>? dataProtectionBackupPolicies,

  /// Volume data protection replication block
  final List<GetVolumeDataProtectionReplication>? dataProtectionReplications,
  final String? encryptionKeySource,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyVaultPrivateEndpointId,

  /// Indicates if the volume is a large volume.
  final bool? largeVolumeEnabled,

  /// The Azure Region where the NetApp Volume exists.
  final String? location,

  /// A list of IPv4 Addresses which should be used to mount the volume.
  final List<String>? mountIpAddresses,
  final String? name,

  /// Network features in use `Basic` or `Standard`.
  final String? networkFeatures,
  final String? poolName,

  /// A list of protocol types enabled on volume.
  final List<String>? protocols,
  final String? resourceGroupName,

  /// Volume security style
  final String? securityStyle,

  /// The service level of the file system.
  final String? serviceLevel,

  /// Limits enumeration of files and folders (that is, listing the contents) in SMB only to users with allowed access on the share.
  final bool? smbAccessBasedEnumerationEnabled,

  /// Limits clients from browsing for an SMB share.
  final bool? smbNonBrowsableEnabled,

  /// The maximum Storage Quota in Gigabytes allowed for a file system.
  final int? storageQuotaInGb,

  /// The ID of a Subnet in which the NetApp Volume resides.
  final String? subnetId,

  /// The unique file path of the volume.
  final String? volumePath,

  /// The Availability Zone in which the Volume is located.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptGrowCapacityPoolForShortTermCloneSplit':
          ?acceptGrowCapacityPoolForShortTermCloneSplit,
      'accountName': ?accountName,
      'dataProtectionAdvancedRansomwares':
          ?switch (dataProtectionAdvancedRansomwares) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetVolumeDataProtectionAdvancedRansomware,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'dataProtectionBackupPolicies': ?switch (dataProtectionBackupPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVolumeDataProtectionBackupPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataProtectionReplications': ?switch (dataProtectionReplications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVolumeDataProtectionReplication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'encryptionKeySource': ?encryptionKeySource,
      'id': ?id,
      'keyVaultPrivateEndpointId': ?keyVaultPrivateEndpointId,
      'largeVolumeEnabled': ?largeVolumeEnabled,
      'location': ?location,
      'mountIpAddresses': ?mountIpAddresses,
      'name': ?name,
      'networkFeatures': ?networkFeatures,
      'poolName': ?poolName,
      'protocols': ?protocols,
      'resourceGroupName': ?resourceGroupName,
      'securityStyle': ?securityStyle,
      'serviceLevel': ?serviceLevel,
      'smbAccessBasedEnumerationEnabled': ?smbAccessBasedEnumerationEnabled,
      'smbNonBrowsableEnabled': ?smbNonBrowsableEnabled,
      'storageQuotaInGb': ?storageQuotaInGb,
      'subnetId': ?subnetId,
      'volumePath': ?volumePath,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptGrowCapacityPoolForShortTermCloneSplit: pulumi.decodeOptional(
        map['acceptGrowCapacityPoolForShortTermCloneSplit'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      dataProtectionAdvancedRansomwares: pulumi.decodeOptional(
        map['dataProtectionAdvancedRansomwares'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeDataProtectionAdvancedRansomware.fromMap,
        ),
      ),
      dataProtectionBackupPolicies: pulumi.decodeOptional(
        map['dataProtectionBackupPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeDataProtectionBackupPolicy.fromMap,
        ),
      ),
      dataProtectionReplications: pulumi.decodeOptional(
        map['dataProtectionReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeDataProtectionReplication.fromMap,
        ),
      ),
      encryptionKeySource: pulumi.decodeOptional(
        map['encryptionKeySource'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultPrivateEndpointId: pulumi.decodeOptional(
        map['keyVaultPrivateEndpointId'],
        pulumi.decodeString,
      ),
      largeVolumeEnabled: pulumi.decodeOptional(
        map['largeVolumeEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mountIpAddresses: pulumi.decodeOptional(
        map['mountIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkFeatures: pulumi.decodeOptional(
        map['networkFeatures'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeOptional(map['poolName'], pulumi.decodeString),
      protocols: pulumi.decodeOptional(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityStyle: pulumi.decodeOptional(
        map['securityStyle'],
        pulumi.decodeString,
      ),
      serviceLevel: pulumi.decodeOptional(
        map['serviceLevel'],
        pulumi.decodeString,
      ),
      smbAccessBasedEnumerationEnabled: pulumi.decodeOptional(
        map['smbAccessBasedEnumerationEnabled'],
        pulumi.decodeBool,
      ),
      smbNonBrowsableEnabled: pulumi.decodeOptional(
        map['smbNonBrowsableEnabled'],
        pulumi.decodeBool,
      ),
      storageQuotaInGb: pulumi.decodeOptional(
        map['storageQuotaInGb'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      volumePath: pulumi.decodeOptional(map['volumePath'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
