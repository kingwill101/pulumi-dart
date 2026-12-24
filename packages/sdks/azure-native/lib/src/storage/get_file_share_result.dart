// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_properties_response_file_share_paid_bursting.dart';
import 'signed_identifier_response.dart';

/// Result data returned by getFileShare.
class const GetFileShareResult({
  /// Access tier for specific share. GpV2 account can choose between TransactionOptimized (default), Hot, and Cool. FileStorage account can choose Premium.
  final String? accessTier,

  /// Indicates the last modification time for share access tier.
  final String? accessTierChangeTime,

  /// Indicates if there is a pending transition for access tier.
  final String? accessTierStatus,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Indicates whether the share was deleted.
  final bool? deleted,

  /// The deleted time if the share was deleted.
  final String? deletedTime,

  /// The authentication protocol that is used for the file share. Can only be specified when creating a share.
  final String? enabledProtocols,

  /// Resource Etag.
  final String? etag,

  /// File Share Paid Bursting properties.
  final FileSharePropertiesResponseFileSharePaidBursting? fileSharePaidBursting,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The calculated burst IOPS of the share. This property is only for file shares created under Files Provisioned v2 account type.
  final int? includedBurstIops,

  /// Returns the date and time the share was last modified.
  final String? lastModifiedTime,

  /// Specifies whether the lease on a share is of infinite or fixed duration, only when the share is leased.
  final String? leaseDuration,

  /// Lease state of the share.
  final String? leaseState,

  /// The lease status of the share.
  final String? leaseStatus,

  /// The calculated maximum burst credits for the share. This property is only for file shares created under Files Provisioned v2 account type.
  final double? maxBurstCreditsForIops,

  /// A name-value pair to associate with the share as metadata.
  final Map<String, String>? metadata,

  /// The name of the resource
  final String? name,

  /// Returns the next allowed provisioned bandwidth downgrade time for the share. This property is only for file shares created under Files Provisioned v2 account type.
  final String? nextAllowedProvisionedBandwidthDowngradeTime,

  /// Returns the next allowed provisioned IOPS downgrade time for the share. This property is only for file shares created under Files Provisioned v2 account type.
  final String? nextAllowedProvisionedIopsDowngradeTime,

  /// Returns the next allowed provisioned storage size downgrade time for the share. This property is only for file shares created under Files Provisioned v1 SSD and Files Provisioned v2 account type
  final String? nextAllowedQuotaDowngradeTime,

  /// The provisioned bandwidth of the share, in mebibytes per second. This property is only for file shares created under Files Provisioned v2 account type. Please refer to the GetFileServiceUsage API response for the minimum and maximum allowed value for provisioned bandwidth.
  final int? provisionedBandwidthMibps,

  /// The provisioned IOPS of the share. This property is only for file shares created under Files Provisioned v2 account type. Please refer to the GetFileServiceUsage API response for the minimum and maximum allowed value for provisioned IOPS.
  final int? provisionedIops,

  /// Remaining retention days for share that was soft deleted.
  final int? remainingRetentionDays,

  /// The property is for NFS share only. The default is NoRootSquash.
  final String? rootSquash,

  /// The provisioned size of the share, in gibibytes. Must be greater than 0, and less than or equal to 5TB (5120). For Large File Shares, the maximum size is 102400. For file shares created under Files Provisioned v2 account type, please refer to the GetFileServiceUsage API response for the minimum and maximum allowed provisioned storage size.
  final int? shareQuota,

  /// The approximate size of the data stored on the share. Note that this value may not include all recently created or recently resized files.
  final double? shareUsageBytes,

  /// List of stored access policies specified on the share.
  final List<SignedIdentifierResponse>? signedIdentifiers,

  /// Creation time of share snapshot returned in the response of list shares with expand param "snapshots".
  final String? snapshotTime,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The version of the share.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'accessTierChangeTime': ?accessTierChangeTime,
      'accessTierStatus': ?accessTierStatus,
      'azureApiVersion': ?azureApiVersion,
      'deleted': ?deleted,
      'deletedTime': ?deletedTime,
      'enabledProtocols': ?enabledProtocols,
      'etag': ?etag,
      'fileSharePaidBursting': ?fileSharePaidBursting?.toMap(),
      'id': ?id,
      'includedBurstIops': ?includedBurstIops,
      'lastModifiedTime': ?lastModifiedTime,
      'leaseDuration': ?leaseDuration,
      'leaseState': ?leaseState,
      'leaseStatus': ?leaseStatus,
      'maxBurstCreditsForIops': ?maxBurstCreditsForIops,
      'metadata': ?metadata,
      'name': ?name,
      'nextAllowedProvisionedBandwidthDowngradeTime':
          ?nextAllowedProvisionedBandwidthDowngradeTime,
      'nextAllowedProvisionedIopsDowngradeTime':
          ?nextAllowedProvisionedIopsDowngradeTime,
      'nextAllowedQuotaDowngradeTime': ?nextAllowedQuotaDowngradeTime,
      'provisionedBandwidthMibps': ?provisionedBandwidthMibps,
      'provisionedIops': ?provisionedIops,
      'remainingRetentionDays': ?remainingRetentionDays,
      'rootSquash': ?rootSquash,
      'shareQuota': ?shareQuota,
      'shareUsageBytes': ?shareUsageBytes,
      'signedIdentifiers': ?switch (signedIdentifiers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SignedIdentifierResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'snapshotTime': ?snapshotTime,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeOptional(map['accessTier'], pulumi.decodeString),
      accessTierChangeTime: pulumi.decodeOptional(
        map['accessTierChangeTime'],
        pulumi.decodeString,
      ),
      accessTierStatus: pulumi.decodeOptional(
        map['accessTierStatus'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deleted: pulumi.decodeOptional(map['deleted'], pulumi.decodeBool),
      deletedTime: pulumi.decodeOptional(
        map['deletedTime'],
        pulumi.decodeString,
      ),
      enabledProtocols: pulumi.decodeOptional(
        map['enabledProtocols'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fileSharePaidBursting: pulumi.decodeNullableObject(
        map['fileSharePaidBursting'],
        FileSharePropertiesResponseFileSharePaidBursting.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includedBurstIops: pulumi.decodeOptional(
        map['includedBurstIops'],
        pulumi.decodeInt,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      leaseDuration: pulumi.decodeOptional(
        map['leaseDuration'],
        pulumi.decodeString,
      ),
      leaseState: pulumi.decodeOptional(map['leaseState'], pulumi.decodeString),
      leaseStatus: pulumi.decodeOptional(
        map['leaseStatus'],
        pulumi.decodeString,
      ),
      maxBurstCreditsForIops: pulumi.decodeOptional(
        map['maxBurstCreditsForIops'],
        pulumi.decodeNumber,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextAllowedProvisionedBandwidthDowngradeTime: pulumi.decodeOptional(
        map['nextAllowedProvisionedBandwidthDowngradeTime'],
        pulumi.decodeString,
      ),
      nextAllowedProvisionedIopsDowngradeTime: pulumi.decodeOptional(
        map['nextAllowedProvisionedIopsDowngradeTime'],
        pulumi.decodeString,
      ),
      nextAllowedQuotaDowngradeTime: pulumi.decodeOptional(
        map['nextAllowedQuotaDowngradeTime'],
        pulumi.decodeString,
      ),
      provisionedBandwidthMibps: pulumi.decodeOptional(
        map['provisionedBandwidthMibps'],
        pulumi.decodeInt,
      ),
      provisionedIops: pulumi.decodeOptional(
        map['provisionedIops'],
        pulumi.decodeInt,
      ),
      remainingRetentionDays: pulumi.decodeOptional(
        map['remainingRetentionDays'],
        pulumi.decodeInt,
      ),
      rootSquash: pulumi.decodeOptional(map['rootSquash'], pulumi.decodeString),
      shareQuota: pulumi.decodeOptional(map['shareQuota'], pulumi.decodeInt),
      shareUsageBytes: pulumi.decodeOptional(
        map['shareUsageBytes'],
        pulumi.decodeNumber,
      ),
      signedIdentifiers: pulumi.decodeOptional(
        map['signedIdentifiers'],
        (value) =>
            pulumi.decodeObjectList(value, SignedIdentifierResponse.fromMap),
      ),
      snapshotTime: pulumi.decodeOptional(
        map['snapshotTime'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
