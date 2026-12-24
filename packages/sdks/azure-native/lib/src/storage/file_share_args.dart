// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_properties_file_share_paid_bursting.dart';
import 'signed_identifier.dart';

/// {@template pulumi_storage_file_share_args_doc}
/// The set of arguments for FileShare.
/// {@endtemplate}
/// {@macro pulumi_storage_file_share_args_doc}
class const FileShareArgs({
  /// Access tier for specific share. GpV2 account can choose between TransactionOptimized (default), Hot, and Cool. FileStorage account can choose Premium.
  final pulumi.Input<dynamic>? accessTier,

  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The authentication protocol that is used for the file share. Can only be specified when creating a share.
  final pulumi.Input<dynamic>? enabledProtocols,

  /// Optional, used to expand the properties within share's properties. Valid values are: snapshots. Should be passed as a string with delimiter ','
  final pulumi.Input<String?>? expand,

  /// File Share Paid Bursting properties.
  final pulumi.Input<FileSharePropertiesFileSharePaidBursting?>?
  fileSharePaidBursting,

  /// A name-value pair to associate with the share as metadata.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The provisioned bandwidth of the share, in mebibytes per second. This property is only for file shares created under Files Provisioned v2 account type. Please refer to the GetFileServiceUsage API response for the minimum and maximum allowed value for provisioned bandwidth.
  final pulumi.Input<int?>? provisionedBandwidthMibps,

  /// The provisioned IOPS of the share. This property is only for file shares created under Files Provisioned v2 account type. Please refer to the GetFileServiceUsage API response for the minimum and maximum allowed value for provisioned IOPS.
  final pulumi.Input<int?>? provisionedIops,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The property is for NFS share only. The default is NoRootSquash.
  final pulumi.Input<dynamic>? rootSquash,

  /// The name of the file share within the specified storage account. File share names must be between 3 and 63 characters in length and use numbers, lower-case letters and dash (-) only. Every dash (-) character must be immediately preceded and followed by a letter or number.
  final pulumi.Input<String?>? shareName,

  /// The provisioned size of the share, in gibibytes. Must be greater than 0, and less than or equal to 5TB (5120). For Large File Shares, the maximum size is 102400. For file shares created under Files Provisioned v2 account type, please refer to the GetFileServiceUsage API response for the minimum and maximum allowed provisioned storage size.
  final pulumi.Input<int?>? shareQuota,

  /// List of stored access policies specified on the share.
  final pulumi.Input<List<SignedIdentifier>?>? signedIdentifiers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'accountName': accountName,
      'enabledProtocols': ?enabledProtocols,
      'expand': ?expand,
      'fileSharePaidBursting':
          ?pulumi.Input.mapOptionalInputValue<
            FileSharePropertiesFileSharePaidBursting,
            Map<String, dynamic>
          >(fileSharePaidBursting, (value) => value.toMap()),
      'metadata': ?metadata,
      'provisionedBandwidthMibps': ?provisionedBandwidthMibps,
      'provisionedIops': ?provisionedIops,
      'resourceGroupName': resourceGroupName,
      'rootSquash': ?rootSquash,
      'shareName': ?shareName,
      'shareQuota': ?shareQuota,
      'signedIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<SignedIdentifier>,
            List<Map<String, dynamic>>
          >(
            signedIdentifiers,
            (value) =>
                pulumi.Input.encodeList<SignedIdentifier, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeOptionalInput(
        map['accessTier'],
        (value) => value,
      ),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      enabledProtocols: pulumi.decodeOptionalInput(
        map['enabledProtocols'],
        (value) => value,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      fileSharePaidBursting: pulumi.decodeOptionalObjectInput(
        map['fileSharePaidBursting'],
        FileSharePropertiesFileSharePaidBursting.fromMap,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisionedBandwidthMibps: pulumi.decodeOptionalInput(
        map['provisionedBandwidthMibps'],
        pulumi.decodeInt,
      ),
      provisionedIops: pulumi.decodeOptionalInput(
        map['provisionedIops'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rootSquash: pulumi.decodeOptionalInput(
        map['rootSquash'],
        (value) => value,
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      shareQuota: pulumi.decodeOptionalInput(
        map['shareQuota'],
        pulumi.decodeInt,
      ),
      signedIdentifiers: pulumi.decodeOptionalInput(
        map['signedIdentifiers'],
        (value) => pulumi.decodeObjectList(value, SignedIdentifier.fromMap),
      ),
    );
  }
}
