// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_cool_access.dart';
import 'volume_data_protection_advanced_ransomware.dart';
import 'volume_data_protection_backup_policy.dart';
import 'volume_data_protection_replication.dart';
import 'volume_data_protection_snapshot_policy.dart';
import 'volume_export_policy_rule.dart';

/// Input properties used for looking up and filtering Volume resources.
class const VolumeState({
  /// While auto splitting the short term clone volume, if the parent pool does not have enough space to accommodate the volume after split, it will be automatically resized, which will lead to increased billing. To accept capacity pool size auto grow and create a short term clone volume, set the property as `Accepted`. If `Declined`, the short term clone volume creation operation will fail. This property can only be used in conjunction with `createFromSnapshotResourceId`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Short-term clones are not supported on large volumes or volumes enabled for cool access. Short-term clones automatically convert to regular volumes after 32 days. For more information, please refer to [Create a short-term clone volume in Azure NetApp Files](https://learn.microsoft.com/en-us/azure/azure-netapp-files/create-short-term-clone)
  final pulumi.Input<String?>? acceptGrowCapacityPoolForShortTermCloneSplit,

  /// The name of the NetApp account in which the NetApp Pool should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? accountName,

  /// Is the NetApp Volume enabled for Azure VMware Solution (AVS) datastore purpose. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? azureVmwareDataStoreEnabled,

  /// A `coolAccess` block as defined below.
  final pulumi.Input<VolumeCoolAccess?>? coolAccess,

  /// Creates volume from snapshot. Following properties must be the same as the original volume where the snapshot was taken from: `protocols`, `subnetId`, `location`, `serviceLevel`, `resourceGroupName` and `accountName`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? createFromSnapshotResourceId,

  /// A `dataProtectionAdvancedRansomware` block as defined below.
  final pulumi.Input<VolumeDataProtectionAdvancedRansomware?>?
  dataProtectionAdvancedRansomware,

  /// A `dataProtectionBackupPolicy` block as defined below.
  final pulumi.Input<VolumeDataProtectionBackupPolicy?>?
  dataProtectionBackupPolicy,

  /// A `dataProtectionReplication` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<VolumeDataProtectionReplication?>?
  dataProtectionReplication,

  /// A `dataProtectionSnapshotPolicy` block as defined below.
  final pulumi.Input<VolumeDataProtectionSnapshotPolicy?>?
  dataProtectionSnapshotPolicy,

  /// The encryption key source, it can be `Microsoft.NetApp` for platform managed keys or `Microsoft.KeyVault` for customer-managed keys. This is required with `keyVaultPrivateEndpointId`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? encryptionKeySource,

  /// One or more `exportPolicyRule` block defined below.
  final pulumi.Input<List<VolumeExportPolicyRule>?>? exportPolicyRules,

  /// Enable to allow Kerberos secured volumes. Requires appropriate export rules. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `kerberosEnabled` requires that the parent `azure.netapp.Account` has a *valid* AD connection defined. If the configuration is invalid, the volume will still be created but in a failed state. This requires manually deleting the volume and recreating it again via Terraform once the AD configuration has been corrected.
  final pulumi.Input<bool?>? kerberosEnabled,

  /// The Private Endpoint ID for Key Vault, which is required when using customer-managed keys. This is required with `encryptionKeySource`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? keyVaultPrivateEndpointId,

  /// A boolean specifying if the volume is a large volume. Defaults to `false`.
  ///
  /// &gt; **Note:** Large volumes must be at least 50 TiB in size and can be up to 1,024 TiB (1 PiB). For more information, please refer to [Requirements and considerations for large volumes](https://learn.microsoft.com/en-us/azure/azure-netapp-files/large-volumes-requirements-considerations)
  final pulumi.Input<bool?>? largeVolumeEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A list of IPv4 Addresses which should be used to mount the volume.
  final pulumi.Input<List<String>?>? mountIpAddresses,

  /// The name of the NetApp Volume. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Indicates which network feature to use, accepted values are `Basic` or `Standard`, it defaults to `Basic` if not defined. This is a feature in public preview and for more information about it and how to register, please refer to [Configure network features for an Azure NetApp Files volume](https://docs.microsoft.com/en-us/azure/azure-netapp-files/configure-network-features).
  final pulumi.Input<String?>? networkFeatures,

  /// The name of the NetApp pool in which the NetApp Volume should be created.
  final pulumi.Input<String?>? poolName,

  /// The target volume protocol expressed as a list. Supported single value include `CIFS`, `NFSv3`, or `NFSv4.1`. If argument is not defined it will default to `NFSv3`. Protocol conversion between `NFSv3` and `NFSv4.1` and vice-versa is supported without recreating the volume, however export policy rules must be updated accordingly to avoid configuration drift (e.g., when converting from `NFSv3` to `NFSv4.1`, set `nfsv3Enabled = false` and `nfsv41Enabled = true` in export policy rules). Dual protocol scenario is supported for CIFS and NFSv3, for more information, please refer to [Create a dual-protocol volume for Azure NetApp Files](https://docs.microsoft.com/azure/azure-netapp-files/create-volumes-dual-protocol) document.
  ///
  /// &gt; **Note:** When converting protocols, ensure that export policy rules are updated to match the new protocol to avoid configuration drift. For example, when changing from NFSv3 to NFSv4.1, update the `protocol` field in export policy rules accordingly.
  final pulumi.Input<List<String>?>? protocols,

  /// The name of the resource group where the NetApp Volume should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Volume security style, accepted values are `unix` or `ntfs`. If not provided, single-protocol volume is created defaulting to `unix` if it is `NFSv3` or `NFSv4.1` volume, if `CIFS`, it will default to `ntfs`. In a dual-protocol volume, if not provided, its value will be `ntfs`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? securityStyle,

  /// The target performance of the file system. Possible values are `Premium`, `Standard`, `Ultra` and `Flexible`.
  ///
  /// &gt; **Note:** When updating `serviceLevel` by migrating it to another Capacity Pool, both `serviceLevel` and `poolName` must be changed, otherwise the volume will be recreated with the specified `serviceLevel`.
  ///
  /// &gt; **Note:** After updating `serviceLevel` the `id` for the volume will change to include the new Capacity Pool so any resources referencing the Volume will be silently removed from state. They will still exist in Azure but need to reimported into Terraform.
  final pulumi.Input<String?>? serviceLevel,

  /// Enable SMB encryption. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? smb3ProtocolEncryptionEnabled,

  /// Limits enumeration of files and folders (that is, listing the contents) in SMB only to users with allowed access on the share. For instance, if a user doesn't have access to read a file or folder in a share with access-based enumeration enabled, then the file or folder doesn't show up in directory listings. Defaults to `false`. For more information, please refer to [Understand NAS share permissions in Azure NetApp Files](https://learn.microsoft.com/en-us/azure/azure-netapp-files/network-attached-storage-permissions#:~:text=security%20for%20administrators.-,Access%2Dbased%20enumeration,in%20an%20Azure%20NetApp%20Files%20SMB%20volume.%20Only%20contosoadmin%20has%20access.,-In%20the%20below)
  final pulumi.Input<bool?>? smbAccessBasedEnumerationEnabled,

  /// Enable SMB Continuous Availability. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? smbContinuousAvailabilityEnabled,

  /// Limits clients from browsing for an SMB share by hiding the share from view in Windows Explorer or when listing shares in "net view." Only end users that know the absolute paths to the share are able to find the share. Defaults to `false`. For more information, please refer to [Understand NAS share permissions in Azure NetApp Files](https://learn.microsoft.com/en-us/azure/azure-netapp-files/network-attached-storage-permissions#:~:text=Non%2Dbrowsable%20shares,find%20the%20share.)
  final pulumi.Input<bool?>? smbNonBrowsableEnabled,

  /// Specifies whether the .snapshot (NFS clients) or ~snapshot (SMB clients) path of a volume is visible. Defaults to `true`.
  final pulumi.Input<bool?>? snapshotDirectoryVisible,

  /// The maximum Storage Quota allowed for a file system in Gigabytes.
  final pulumi.Input<int?>? storageQuotaInGb,

  /// The ID of the Subnet the NetApp Volume resides in, which must have the `Microsoft.NetApp/volumes` delegation. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subnetId,

  /// A mapping of tags to assign to the resource.
  ///
  /// &gt; **Note:** It is highly recommended to use the **lifecycle** property as noted in the example since it will prevent an accidental deletion of the volume if the `protocols` argument changes to a different protocol type.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Throughput of this volume in Mibps.
  final pulumi.Input<double?>? throughputInMibps,

  /// A unique file path for the volume. Used when creating mount targets. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? volumePath,

  /// Specifies the Availability Zone in which the Volume should be located. Possible values are `1`, `2` and `3`. Changing this forces a new resource to be created. This feature is currently in preview, for more information on how to enable it, please refer to [Manage availability zone volume placement for Azure NetApp Files](https://learn.microsoft.com/en-us/azure/azure-netapp-files/manage-availability-zone-volume-placement#register-the-feature).
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptGrowCapacityPoolForShortTermCloneSplit':
          ?acceptGrowCapacityPoolForShortTermCloneSplit,
      'accountName': ?accountName,
      'azureVmwareDataStoreEnabled': ?azureVmwareDataStoreEnabled,
      'coolAccess':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeCoolAccess,
            Map<String, dynamic>
          >(coolAccess, (value) => value.toMap()),
      'createFromSnapshotResourceId': ?createFromSnapshotResourceId,
      'dataProtectionAdvancedRansomware':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeDataProtectionAdvancedRansomware,
            Map<String, dynamic>
          >(dataProtectionAdvancedRansomware, (value) => value.toMap()),
      'dataProtectionBackupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeDataProtectionBackupPolicy,
            Map<String, dynamic>
          >(dataProtectionBackupPolicy, (value) => value.toMap()),
      'dataProtectionReplication':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeDataProtectionReplication,
            Map<String, dynamic>
          >(dataProtectionReplication, (value) => value.toMap()),
      'dataProtectionSnapshotPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeDataProtectionSnapshotPolicy,
            Map<String, dynamic>
          >(dataProtectionSnapshotPolicy, (value) => value.toMap()),
      'encryptionKeySource': ?encryptionKeySource,
      'exportPolicyRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeExportPolicyRule>,
            List<Map<String, dynamic>>
          >(
            exportPolicyRules,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeExportPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kerberosEnabled': ?kerberosEnabled,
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
      'smb3ProtocolEncryptionEnabled': ?smb3ProtocolEncryptionEnabled,
      'smbAccessBasedEnumerationEnabled': ?smbAccessBasedEnumerationEnabled,
      'smbContinuousAvailabilityEnabled': ?smbContinuousAvailabilityEnabled,
      'smbNonBrowsableEnabled': ?smbNonBrowsableEnabled,
      'snapshotDirectoryVisible': ?snapshotDirectoryVisible,
      'storageQuotaInGb': ?storageQuotaInGb,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'throughputInMibps': ?throughputInMibps,
      'volumePath': ?volumePath,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptGrowCapacityPoolForShortTermCloneSplit: pulumi.decodeOptionalInput(
        map['acceptGrowCapacityPoolForShortTermCloneSplit'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      azureVmwareDataStoreEnabled: pulumi.decodeOptionalInput(
        map['azureVmwareDataStoreEnabled'],
        pulumi.decodeBool,
      ),
      coolAccess: pulumi.decodeOptionalObjectInput(
        map['coolAccess'],
        VolumeCoolAccess.fromMap,
      ),
      createFromSnapshotResourceId: pulumi.decodeOptionalInput(
        map['createFromSnapshotResourceId'],
        pulumi.decodeString,
      ),
      dataProtectionAdvancedRansomware: pulumi.decodeOptionalObjectInput(
        map['dataProtectionAdvancedRansomware'],
        VolumeDataProtectionAdvancedRansomware.fromMap,
      ),
      dataProtectionBackupPolicy: pulumi.decodeOptionalObjectInput(
        map['dataProtectionBackupPolicy'],
        VolumeDataProtectionBackupPolicy.fromMap,
      ),
      dataProtectionReplication: pulumi.decodeOptionalObjectInput(
        map['dataProtectionReplication'],
        VolumeDataProtectionReplication.fromMap,
      ),
      dataProtectionSnapshotPolicy: pulumi.decodeOptionalObjectInput(
        map['dataProtectionSnapshotPolicy'],
        VolumeDataProtectionSnapshotPolicy.fromMap,
      ),
      encryptionKeySource: pulumi.decodeOptionalInput(
        map['encryptionKeySource'],
        pulumi.decodeString,
      ),
      exportPolicyRules: pulumi.decodeOptionalInput(
        map['exportPolicyRules'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeExportPolicyRule.fromMap),
      ),
      kerberosEnabled: pulumi.decodeOptionalInput(
        map['kerberosEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultPrivateEndpointId: pulumi.decodeOptionalInput(
        map['keyVaultPrivateEndpointId'],
        pulumi.decodeString,
      ),
      largeVolumeEnabled: pulumi.decodeOptionalInput(
        map['largeVolumeEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mountIpAddresses: pulumi.decodeOptionalInput(
        map['mountIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkFeatures: pulumi.decodeOptionalInput(
        map['networkFeatures'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityStyle: pulumi.decodeOptionalInput(
        map['securityStyle'],
        pulumi.decodeString,
      ),
      serviceLevel: pulumi.decodeOptionalInput(
        map['serviceLevel'],
        pulumi.decodeString,
      ),
      smb3ProtocolEncryptionEnabled: pulumi.decodeOptionalInput(
        map['smb3ProtocolEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      smbAccessBasedEnumerationEnabled: pulumi.decodeOptionalInput(
        map['smbAccessBasedEnumerationEnabled'],
        pulumi.decodeBool,
      ),
      smbContinuousAvailabilityEnabled: pulumi.decodeOptionalInput(
        map['smbContinuousAvailabilityEnabled'],
        pulumi.decodeBool,
      ),
      smbNonBrowsableEnabled: pulumi.decodeOptionalInput(
        map['smbNonBrowsableEnabled'],
        pulumi.decodeBool,
      ),
      snapshotDirectoryVisible: pulumi.decodeOptionalInput(
        map['snapshotDirectoryVisible'],
        pulumi.decodeBool,
      ),
      storageQuotaInGb: pulumi.decodeOptionalInput(
        map['storageQuotaInGb'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputInMibps: pulumi.decodeOptionalInput(
        map['throughputInMibps'],
        pulumi.decodeNumber,
      ),
      volumePath: pulumi.decodeOptionalInput(
        map['volumePath'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
