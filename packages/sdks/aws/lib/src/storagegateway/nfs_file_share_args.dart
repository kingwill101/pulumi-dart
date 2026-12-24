// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_file_share_cache_attributes.dart';
import 'nfs_file_share_nfs_file_share_defaults.dart';

/// {@template pulumi_storagegateway_nfs_file_share_nfs_file_share_args_doc}
/// The set of arguments for NfsFileShare.
/// {@endtemplate}
/// {@macro pulumi_storagegateway_nfs_file_share_nfs_file_share_args_doc}
class const NfsFileShareArgs({
  /// ARN of the storage used for audit logs.
  final pulumi.Input<String?>? auditDestinationArn,

  /// The region of the S3 bucket used by the file share. Required when specifying `vpcEndpointDnsName`.
  final pulumi.Input<String?>? bucketRegion,

  /// Refresh cache information. see Cache Attributes for more details.
  final pulumi.Input<NfsFileShareCacheAttributes?>? cacheAttributes,

  /// The list of clients that are allowed to access the file gateway. The list must contain either valid IP addresses or valid CIDR blocks. Set to `["0.0.0.0/0"]` to not limit access. Minimum 1 item. Maximum 100 items.
  required final pulumi.Input<List<String>> clientLists,

  /// The default [storage class](https://docs.aws.amazon.com/storagegateway/latest/APIReference/API_CreateNFSFileShare.html#StorageGateway-CreateNFSFileShare-request-DefaultStorageClass) for objects put into an Amazon S3 bucket by the file gateway. Defaults to `S3_STANDARD`.
  final pulumi.Input<String?>? defaultStorageClass,

  /// The name of the file share. Must be set if an S3 prefix name is set in `locationArn`.
  final pulumi.Input<String?>? fileShareName,

  /// ARN of the file gateway.
  required final pulumi.Input<String> gatewayArn,

  /// Boolean value that enables guessing of the MIME type for uploaded objects based on file extensions. Defaults to `true`.
  final pulumi.Input<bool?>? guessMimeTypeEnabled,

  /// Boolean value if `true` to use Amazon S3 server side encryption with your own AWS KMS key, or `false` to use a key managed by Amazon S3. Defaults to `false`.
  final pulumi.Input<bool?>? kmsEncrypted,

  /// ARN for KMS key used for Amazon S3 server side encryption. This value can only be set when `kmsEncrypted` is true.
  final pulumi.Input<String?>? kmsKeyArn,

  /// The ARN of the backed storage used for storing file data.
  required final pulumi.Input<String> locationArn,

  /// Nested argument with file share default values. More information below. see NFS File Share Defaults for more details.
  final pulumi.Input<NfsFileShareNfsFileShareDefaults?>? nfsFileShareDefaults,

  /// The notification policy of the file share. For more information see the [AWS Documentation](https://docs.aws.amazon.com/storagegateway/latest/APIReference/API_CreateNFSFileShare.html#StorageGateway-CreateNFSFileShare-request-NotificationPolicy). Default value is `{}`.
  final pulumi.Input<String?>? notificationPolicy,

  /// Access Control List permission for S3 objects. Defaults to `private`.
  final pulumi.Input<String?>? objectAcl,

  /// Boolean to indicate write status of file share. File share does not accept writes if `true`. Defaults to `false`.
  final pulumi.Input<bool?>? readOnly,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Boolean who pays the cost of the request and the data download from the Amazon S3 bucket. Set this value to `true` if you want the requester to pay instead of the bucket owner. Defaults to `false`.
  final pulumi.Input<bool?>? requesterPays,

  /// The ARN of the AWS Identity and Access Management (IAM) role that a file gateway assumes when it accesses the underlying storage.
  required final pulumi.Input<String> roleArn,

  /// Maps a user to anonymous user. Defaults to `RootSquash`. Valid values: `RootSquash` (only root is mapped to anonymous user), `NoSquash` (no one is mapped to anonymous user), `AllSquash` (everyone is mapped to anonymous user)
  final pulumi.Input<String?>? squash,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The DNS name of the VPC endpoint for S3 PrivateLink.
  final pulumi.Input<String?>? vpcEndpointDnsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditDestinationArn': ?auditDestinationArn,
      'bucketRegion': ?bucketRegion,
      'cacheAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            NfsFileShareCacheAttributes,
            Map<String, dynamic>
          >(cacheAttributes, (value) => value.toMap()),
      'clientLists': clientLists,
      'defaultStorageClass': ?defaultStorageClass,
      'fileShareName': ?fileShareName,
      'gatewayArn': gatewayArn,
      'guessMimeTypeEnabled': ?guessMimeTypeEnabled,
      'kmsEncrypted': ?kmsEncrypted,
      'kmsKeyArn': ?kmsKeyArn,
      'locationArn': locationArn,
      'nfsFileShareDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            NfsFileShareNfsFileShareDefaults,
            Map<String, dynamic>
          >(nfsFileShareDefaults, (value) => value.toMap()),
      'notificationPolicy': ?notificationPolicy,
      'objectAcl': ?objectAcl,
      'readOnly': ?readOnly,
      'region': ?region,
      'requesterPays': ?requesterPays,
      'roleArn': roleArn,
      'squash': ?squash,
      'tags': ?tags,
      'vpcEndpointDnsName': ?vpcEndpointDnsName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditDestinationArn: pulumi.decodeOptionalInput(
        map['auditDestinationArn'],
        pulumi.decodeString,
      ),
      bucketRegion: pulumi.decodeOptionalInput(
        map['bucketRegion'],
        pulumi.decodeString,
      ),
      cacheAttributes: pulumi.decodeOptionalObjectInput(
        map['cacheAttributes'],
        NfsFileShareCacheAttributes.fromMap,
      ),
      clientLists: pulumi.decodeInput(
        map['clientLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultStorageClass: pulumi.decodeOptionalInput(
        map['defaultStorageClass'],
        pulumi.decodeString,
      ),
      fileShareName: pulumi.decodeOptionalInput(
        map['fileShareName'],
        pulumi.decodeString,
      ),
      gatewayArn: pulumi.decodeInput(map['gatewayArn'], pulumi.decodeString),
      guessMimeTypeEnabled: pulumi.decodeOptionalInput(
        map['guessMimeTypeEnabled'],
        pulumi.decodeBool,
      ),
      kmsEncrypted: pulumi.decodeOptionalInput(
        map['kmsEncrypted'],
        pulumi.decodeBool,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      locationArn: pulumi.decodeInput(map['locationArn'], pulumi.decodeString),
      nfsFileShareDefaults: pulumi.decodeOptionalObjectInput(
        map['nfsFileShareDefaults'],
        NfsFileShareNfsFileShareDefaults.fromMap,
      ),
      notificationPolicy: pulumi.decodeOptionalInput(
        map['notificationPolicy'],
        pulumi.decodeString,
      ),
      objectAcl: pulumi.decodeOptionalInput(
        map['objectAcl'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requesterPays: pulumi.decodeOptionalInput(
        map['requesterPays'],
        pulumi.decodeBool,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      squash: pulumi.decodeOptionalInput(map['squash'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcEndpointDnsName: pulumi.decodeOptionalInput(
        map['vpcEndpointDnsName'],
        pulumi.decodeString,
      ),
    );
  }
}
