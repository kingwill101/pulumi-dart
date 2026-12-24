// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_group_sap_hana_volume_data_protection_replication.dart';
import 'volume_group_sap_hana_volume_data_protection_snapshot_policy.dart';
import 'volume_group_sap_hana_volume_export_policy_rule.dart';

class const VolumeGroupSapHanaVolume({
  /// The ID of the Capacity Pool. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> capacityPoolId,

  /// A `dataProtectionReplication` block as defined below. Changing this forces a new Application Volume Group to be created and data will be lost.
  final pulumi.Input<VolumeGroupSapHanaVolumeDataProtectionReplication?>?
  dataProtectionReplication,

  /// A `dataProtectionSnapshotPolicy` block as defined below.
  final pulumi.Input<VolumeGroupSapHanaVolumeDataProtectionSnapshotPolicy?>?
  dataProtectionSnapshotPolicy,

  /// The encryption key source, it can be `Microsoft.NetApp` for platform managed keys or `Microsoft.KeyVault` for customer-managed keys. This is required with `keyVaultPrivateEndpointId`. Changing this forces a new Application Volume Group to be created and data will be lost.
  final pulumi.Input<String?>? encryptionKeySource,

  /// One or more `exportPolicyRule` blocks as defined below.
  required final pulumi.Input<List<VolumeGroupSapHanaVolumeExportPolicyRule>>
  exportPolicyRules,

  /// The ID of the Application Volume Group.
  final pulumi.Input<String?>? id,

  /// The Private Endpoint ID for Key Vault, which is required when using customer-managed keys. This is required with `encryptionKeySource`. Changing this forces a new Application Volume Group to be created and data will be lost.
  final pulumi.Input<String?>? keyVaultPrivateEndpointId,
  final pulumi.Input<List<String>?>? mountIpAddresses,

  /// The name which should be used for this volume. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> name,

  /// Network features of the volume. Possible values are `Basic` or `Standard`. Default value is `Basic`. Changing this forces a new Application Volume Group to be created and data will be lost.
  final pulumi.Input<String?>? networkFeatures,

  /// The target volume protocol expressed as a list. Protocol conversion between `NFSv3` and `NFSv4.1` and vice-versa is supported without recreating the volume group, however export policy rules must be updated accordingly to avoid configuration drift (e.g., when converting from `NFSv3` to `NFSv4.1`, set `nfsv3Enabled = false` and `nfsv41Enabled = true` in export policy rules). Supported values include `NFSv3` or `NFSv4.1`, multi-protocol is not supported. Please check [Configure application volume groups for the SAP HANA REST API](https://learn.microsoft.com/en-us/azure/azure-netapp-files/configure-application-volume-group-sap-hana-api) document for details.
  ///
  /// &gt; **Note:** NFSv3 protocol is only supported for backup volumes (`data-backup`, `log-backup`) in SAP HANA volume groups. Critical volumes (`data`, `log`, `shared`) must use NFSv4.1. When converting protocols on backup volumes, ensure export policy rules are updated accordingly to avoid configuration drift.
  required final pulumi.Input<String> protocols,

  /// The ID of the proximity placement group. Changing this forces a new Application Volume Group to be created and data will be lost. For SAP-HANA application, it is required to have PPG enabled so Azure NetApp Files can pin the volumes next to your compute resources, please check [Requirements and considerations for application volume group for SAP HANA](https://learn.microsoft.com/en-us/azure/azure-netapp-files/application-volume-group-considerations) for details and other requirements.
  final pulumi.Input<String?>? proximityPlacementGroupId,

  /// Volume security style. Possible values are `ntfs` and `unix`. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> securityStyle,

  /// Volume security style. Possible values are `Premium`, `Standard`, `Ultra` and `Flexible`. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> serviceLevel,

  /// Specifies whether the .snapshot (NFS clients) path of a volume is visible. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<bool> snapshotDirectoryVisible,

  /// The maximum Storage Quota allowed for a file system in Gigabytes.
  required final pulumi.Input<int> storageQuotaInGb,

  /// The ID of the Subnet the NetApp Volume resides in, which must have the `Microsoft.NetApp/volumes` delegation. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> subnetId,

  /// A mapping of tags which should be assigned to the Application Volume Group.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Throughput of this volume in Mibps.
  required final pulumi.Input<double> throughputInMibps,

  /// A unique file path for the volume. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> volumePath,

  /// Volume specification name. Possible values are `data`, `log`, `shared`, `data-backup` and `log-backup`. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> volumeSpecName,

  /// Specifies the Availability Zone in which the Volume should be located. Possible values are `1`, `2` and `3`. This feature is currently in preview, for more information on how to enable it, please refer to [Manage availability zone volume placement for Azure NetApp Files](https://learn.microsoft.com/en-us/azure/azure-netapp-files/manage-availability-zone-volume-placement). Changing this forces a new Application Volume Group to be created and data will be lost.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityPoolId': capacityPoolId,
      'dataProtectionReplication':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeGroupSapHanaVolumeDataProtectionReplication,
            Map<String, dynamic>
          >(dataProtectionReplication, (value) => value.toMap()),
      'dataProtectionSnapshotPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeGroupSapHanaVolumeDataProtectionSnapshotPolicy,
            Map<String, dynamic>
          >(dataProtectionSnapshotPolicy, (value) => value.toMap()),
      'encryptionKeySource': ?encryptionKeySource,
      'exportPolicyRules':
          pulumi.Input.mapInputValue<
            List<VolumeGroupSapHanaVolumeExportPolicyRule>,
            List<Map<String, dynamic>>
          >(
            exportPolicyRules,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeGroupSapHanaVolumeExportPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'keyVaultPrivateEndpointId': ?keyVaultPrivateEndpointId,
      'mountIpAddresses': ?mountIpAddresses,
      'name': name,
      'networkFeatures': ?networkFeatures,
      'protocols': protocols,
      'proximityPlacementGroupId': ?proximityPlacementGroupId,
      'securityStyle': securityStyle,
      'serviceLevel': serviceLevel,
      'snapshotDirectoryVisible': snapshotDirectoryVisible,
      'storageQuotaInGb': storageQuotaInGb,
      'subnetId': subnetId,
      'tags': ?tags,
      'throughputInMibps': throughputInMibps,
      'volumePath': volumePath,
      'volumeSpecName': volumeSpecName,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityPoolId: pulumi.decodeInput(
        map['capacityPoolId'],
        pulumi.decodeString,
      ),
      dataProtectionReplication: pulumi.decodeOptionalObjectInput(
        map['dataProtectionReplication'],
        VolumeGroupSapHanaVolumeDataProtectionReplication.fromMap,
      ),
      dataProtectionSnapshotPolicy: pulumi.decodeOptionalObjectInput(
        map['dataProtectionSnapshotPolicy'],
        VolumeGroupSapHanaVolumeDataProtectionSnapshotPolicy.fromMap,
      ),
      encryptionKeySource: pulumi.decodeOptionalInput(
        map['encryptionKeySource'],
        pulumi.decodeString,
      ),
      exportPolicyRules: pulumi.decodeInput(
        map['exportPolicyRules'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeGroupSapHanaVolumeExportPolicyRule.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      keyVaultPrivateEndpointId: pulumi.decodeOptionalInput(
        map['keyVaultPrivateEndpointId'],
        pulumi.decodeString,
      ),
      mountIpAddresses: pulumi.decodeOptionalInput(
        map['mountIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkFeatures: pulumi.decodeOptionalInput(
        map['networkFeatures'],
        pulumi.decodeString,
      ),
      protocols: pulumi.decodeInput(map['protocols'], pulumi.decodeString),
      proximityPlacementGroupId: pulumi.decodeOptionalInput(
        map['proximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      securityStyle: pulumi.decodeInput(
        map['securityStyle'],
        pulumi.decodeString,
      ),
      serviceLevel: pulumi.decodeInput(
        map['serviceLevel'],
        pulumi.decodeString,
      ),
      snapshotDirectoryVisible: pulumi.decodeInput(
        map['snapshotDirectoryVisible'],
        pulumi.decodeBool,
      ),
      storageQuotaInGb: pulumi.decodeInput(
        map['storageQuotaInGb'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputInMibps: pulumi.decodeInput(
        map['throughputInMibps'],
        pulumi.decodeNumber,
      ),
      volumePath: pulumi.decodeInput(map['volumePath'], pulumi.decodeString),
      volumeSpecName: pulumi.decodeInput(
        map['volumeSpecName'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
