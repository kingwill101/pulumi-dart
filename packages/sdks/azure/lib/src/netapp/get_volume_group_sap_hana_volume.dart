// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_volume_group_sap_hana_volume_data_protection_replication.dart';
import 'get_volume_group_sap_hana_volume_data_protection_snapshot_policy.dart';
import 'get_volume_group_sap_hana_volume_export_policy_rule.dart';

class const GetVolumeGroupSapHanaVolume({
  /// The ID of the Capacity Pool.
  required final pulumi.Input<String> capacityPoolId,

  /// A `dataProtectionReplication` block as defined below.
  required final pulumi.Input<
    List<GetVolumeGroupSapHanaVolumeDataProtectionReplication>
  >
  dataProtectionReplications,

  /// A `dataProtectionSnapshotPolicy` block as defined below.
  required final pulumi.Input<
    List<GetVolumeGroupSapHanaVolumeDataProtectionSnapshotPolicy>
  >
  dataProtectionSnapshotPolicies,

  /// The encryption key source, it can be `Microsoft.NetApp` for platform managed keys or `Microsoft.KeyVault` for customer-managed keys.
  required final pulumi.Input<String> encryptionKeySource,

  /// A `exportPolicyRule` block as defined below.
  required final pulumi.Input<List<GetVolumeGroupSapHanaVolumeExportPolicyRule>>
  exportPolicyRules,

  /// Volume ID.
  required final pulumi.Input<String> id,

  /// The Private Endpoint ID for Key Vault, which is required when using customer-managed keys.
  required final pulumi.Input<String> keyVaultPrivateEndpointId,

  /// A `mountIpAddresses` block as defined below.
  required final pulumi.Input<List<String>> mountIpAddresses,

  /// The name of this Application Volume Group for SAP HANA application.
  required final pulumi.Input<String> name,

  /// Network features of the volume.
  required final pulumi.Input<String> networkFeatures,

  /// A `protocols` block as defined below.
  required final pulumi.Input<List<String>> protocols,

  /// The ID of the proximity placement group.
  required final pulumi.Input<String> proximityPlacementGroupId,

  /// Volume security style.
  required final pulumi.Input<String> securityStyle,

  /// The target performance of the file system.
  required final pulumi.Input<String> serviceLevel,

  /// Is the .snapshot (NFS clients) path of a volume visible?
  required final pulumi.Input<bool> snapshotDirectoryVisible,

  /// The maximum Storage Quota allowed for a file system in Gigabytes.
  required final pulumi.Input<int> storageQuotaInGb,

  /// The ID of the Subnet the NetApp Volume resides in.
  required final pulumi.Input<String> subnetId,

  /// A mapping of tags assigned to the Application Volume Group.
  required final pulumi.Input<Map<String, String>> tags,

  /// Throughput of this volume in Mibps.
  required final pulumi.Input<double> throughputInMibps,

  /// A unique file path for the volume.
  required final pulumi.Input<String> volumePath,

  /// Volume spec name.
  required final pulumi.Input<String> volumeSpecName,

  /// Specifies the Availability Zone in which the Volume is located.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityPoolId': capacityPoolId,
      'dataProtectionReplications':
          pulumi.Input.mapInputValue<
            List<GetVolumeGroupSapHanaVolumeDataProtectionReplication>,
            List<Map<String, dynamic>>
          >(
            dataProtectionReplications,
            (value) =>
                pulumi.Input.encodeList<
                  GetVolumeGroupSapHanaVolumeDataProtectionReplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataProtectionSnapshotPolicies':
          pulumi.Input.mapInputValue<
            List<GetVolumeGroupSapHanaVolumeDataProtectionSnapshotPolicy>,
            List<Map<String, dynamic>>
          >(
            dataProtectionSnapshotPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetVolumeGroupSapHanaVolumeDataProtectionSnapshotPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionKeySource': encryptionKeySource,
      'exportPolicyRules':
          pulumi.Input.mapInputValue<
            List<GetVolumeGroupSapHanaVolumeExportPolicyRule>,
            List<Map<String, dynamic>>
          >(
            exportPolicyRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetVolumeGroupSapHanaVolumeExportPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'keyVaultPrivateEndpointId': keyVaultPrivateEndpointId,
      'mountIpAddresses': mountIpAddresses,
      'name': name,
      'networkFeatures': networkFeatures,
      'protocols': protocols,
      'proximityPlacementGroupId': proximityPlacementGroupId,
      'securityStyle': securityStyle,
      'serviceLevel': serviceLevel,
      'snapshotDirectoryVisible': snapshotDirectoryVisible,
      'storageQuotaInGb': storageQuotaInGb,
      'subnetId': subnetId,
      'tags': tags,
      'throughputInMibps': throughputInMibps,
      'volumePath': volumePath,
      'volumeSpecName': volumeSpecName,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityPoolId: pulumi.decodeInput(
        map['capacityPoolId'],
        pulumi.decodeString,
      ),
      dataProtectionReplications: pulumi.decodeInput(
        map['dataProtectionReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeGroupSapHanaVolumeDataProtectionReplication.fromMap,
        ),
      ),
      dataProtectionSnapshotPolicies: pulumi.decodeInput(
        map['dataProtectionSnapshotPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeGroupSapHanaVolumeDataProtectionSnapshotPolicy.fromMap,
        ),
      ),
      encryptionKeySource: pulumi.decodeInput(
        map['encryptionKeySource'],
        pulumi.decodeString,
      ),
      exportPolicyRules: pulumi.decodeInput(
        map['exportPolicyRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeGroupSapHanaVolumeExportPolicyRule.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      keyVaultPrivateEndpointId: pulumi.decodeInput(
        map['keyVaultPrivateEndpointId'],
        pulumi.decodeString,
      ),
      mountIpAddresses: pulumi.decodeInput(
        map['mountIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkFeatures: pulumi.decodeInput(
        map['networkFeatures'],
        pulumi.decodeString,
      ),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proximityPlacementGroupId: pulumi.decodeInput(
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
      tags: pulumi.decodeInput(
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
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
