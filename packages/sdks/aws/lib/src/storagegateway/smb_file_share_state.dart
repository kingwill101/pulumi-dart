// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smb_file_share_cache_attributes.dart';

/// Input properties used for looking up and filtering SmbFileShare resources.
class const SmbFileShareState({
  /// The files and folders on this share will only be visible to users with read access. Default value is `false`.
  final pulumi.Input<bool?>? accessBasedEnumeration,

  /// A list of users in the Active Directory that have admin access to the file share. Only valid if `authentication` is set to `ActiveDirectory`.
  final pulumi.Input<List<String>?>? adminUserLists,

  /// ARN of the SMB File Share.
  final pulumi.Input<String?>? arn,

  /// ARN of the CloudWatch Log Group used for the audit logs.
  final pulumi.Input<String?>? auditDestinationArn,

  /// The authentication method that users use to access the file share. Defaults to `ActiveDirectory`. Valid values: `ActiveDirectory`, `GuestAccess`.
  final pulumi.Input<String?>? authentication,

  /// The region of the S3 buck used by the file share. Required when specifying a `vpcEndpointDnsName`.
  final pulumi.Input<String?>? bucketRegion,

  /// Refresh cache information. see `cacheAttributes` Block for more details.
  final pulumi.Input<SmbFileShareCacheAttributes?>? cacheAttributes,

  /// The case of an object name in an Amazon S3 bucket. For `ClientSpecified`, the client determines the case sensitivity. For `CaseSensitive`, the gateway determines the case sensitivity. The default value is `ClientSpecified`.
  final pulumi.Input<String?>? caseSensitivity,

  /// The default [storage class](https://docs.aws.amazon.com/storagegateway/latest/APIReference/API_CreateNFSFileShare.html#StorageGateway-CreateNFSFileShare-request-DefaultStorageClass) for objects put into an Amazon S3 bucket by the file gateway. Defaults to `S3_STANDARD`.
  final pulumi.Input<String?>? defaultStorageClass,

  /// The name of the file share. Must be set if an S3 prefix name is set in `locationArn`.
  final pulumi.Input<String?>? fileShareName,

  /// ID of the SMB File Share.
  final pulumi.Input<String?>? fileshareId,

  /// ARN of the file gateway.
  final pulumi.Input<String?>? gatewayArn,

  /// Boolean value that enables guessing of the MIME type for uploaded objects based on file extensions. Defaults to `true`.
  final pulumi.Input<bool?>? guessMimeTypeEnabled,

  /// A list of users in the Active Directory that are not allowed to access the file share. Only valid if `authentication` is set to `ActiveDirectory`.
  final pulumi.Input<List<String>?>? invalidUserLists,

  /// Boolean value if `true` to use Amazon S3 server side encryption with your own AWS KMS key, or `false` to use a key managed by Amazon S3. Defaults to `false`.
  final pulumi.Input<bool?>? kmsEncrypted,

  /// ARN for KMS key used for Amazon S3 server side encryption. This value can only be set when `kmsEncrypted` is true.
  final pulumi.Input<String?>? kmsKeyArn,

  /// The ARN of the backed storage used for storing file data.
  final pulumi.Input<String?>? locationArn,

  /// The notification policy of the file share. For more information see the [AWS Documentation](https://docs.aws.amazon.com/storagegateway/latest/APIReference/API_CreateNFSFileShare.html#StorageGateway-CreateNFSFileShare-request-NotificationPolicy). Default value is `{}`.
  final pulumi.Input<String?>? notificationPolicy,

  /// Access Control List permission for S3 objects. Defaults to `private`.
  final pulumi.Input<String?>? objectAcl,

  /// Boolean to indicate Opportunistic lock (oplock) status. Defaults to `true`.
  final pulumi.Input<bool?>? oplocksEnabled,

  /// File share path used by the NFS client to identify the mount point.
  final pulumi.Input<String?>? path,

  /// Boolean to indicate write status of file share. File share does not accept writes if `true`. Defaults to `false`.
  final pulumi.Input<bool?>? readOnly,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Boolean who pays the cost of the request and the data download from the Amazon S3 bucket. Set this value to `true` if you want the requester to pay instead of the bucket owner. Defaults to `false`.
  final pulumi.Input<bool?>? requesterPays,

  /// The ARN of the AWS Identity and Access Management (IAM) role that a file gateway assumes when it accesses the underlying storage.
  final pulumi.Input<String?>? roleArn,

  /// Set this value to `true` to enable ACL (access control list) on the SMB fileshare. Set it to `false` to map file and directory permissions to the POSIX permissions. This setting applies only to `ActiveDirectory` authentication type.
  final pulumi.Input<bool?>? smbAclEnabled,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// **Note:** If you have previously included a `cacheAttributes` block in your configuration, removing it will not reset the refresh cache value and the previous value will remain. You must explicitly set a new value to change it.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// A list of users in the Active Directory that are allowed to access the file share. If you need to specify an Active directory group, add '@' before the name of the group. It will be set on Allowed group in AWS console. Only valid if `authentication` is set to `ActiveDirectory`.
  final pulumi.Input<List<String>?>? validUserLists,

  /// The DNS name of the VPC endpoint for S3 private link.
  final pulumi.Input<String?>? vpcEndpointDnsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessBasedEnumeration': ?accessBasedEnumeration,
      'adminUserLists': ?adminUserLists,
      'arn': ?arn,
      'auditDestinationArn': ?auditDestinationArn,
      'authentication': ?authentication,
      'bucketRegion': ?bucketRegion,
      'cacheAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            SmbFileShareCacheAttributes,
            Map<String, dynamic>
          >(cacheAttributes, (value) => value.toMap()),
      'caseSensitivity': ?caseSensitivity,
      'defaultStorageClass': ?defaultStorageClass,
      'fileShareName': ?fileShareName,
      'fileshareId': ?fileshareId,
      'gatewayArn': ?gatewayArn,
      'guessMimeTypeEnabled': ?guessMimeTypeEnabled,
      'invalidUserLists': ?invalidUserLists,
      'kmsEncrypted': ?kmsEncrypted,
      'kmsKeyArn': ?kmsKeyArn,
      'locationArn': ?locationArn,
      'notificationPolicy': ?notificationPolicy,
      'objectAcl': ?objectAcl,
      'oplocksEnabled': ?oplocksEnabled,
      'path': ?path,
      'readOnly': ?readOnly,
      'region': ?region,
      'requesterPays': ?requesterPays,
      'roleArn': ?roleArn,
      'smbAclEnabled': ?smbAclEnabled,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'validUserLists': ?validUserLists,
      'vpcEndpointDnsName': ?vpcEndpointDnsName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessBasedEnumeration: pulumi.decodeOptionalInput(
        map['accessBasedEnumeration'],
        pulumi.decodeBool,
      ),
      adminUserLists: pulumi.decodeOptionalInput(
        map['adminUserLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      auditDestinationArn: pulumi.decodeOptionalInput(
        map['auditDestinationArn'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        pulumi.decodeString,
      ),
      bucketRegion: pulumi.decodeOptionalInput(
        map['bucketRegion'],
        pulumi.decodeString,
      ),
      cacheAttributes: pulumi.decodeOptionalObjectInput(
        map['cacheAttributes'],
        SmbFileShareCacheAttributes.fromMap,
      ),
      caseSensitivity: pulumi.decodeOptionalInput(
        map['caseSensitivity'],
        pulumi.decodeString,
      ),
      defaultStorageClass: pulumi.decodeOptionalInput(
        map['defaultStorageClass'],
        pulumi.decodeString,
      ),
      fileShareName: pulumi.decodeOptionalInput(
        map['fileShareName'],
        pulumi.decodeString,
      ),
      fileshareId: pulumi.decodeOptionalInput(
        map['fileshareId'],
        pulumi.decodeString,
      ),
      gatewayArn: pulumi.decodeOptionalInput(
        map['gatewayArn'],
        pulumi.decodeString,
      ),
      guessMimeTypeEnabled: pulumi.decodeOptionalInput(
        map['guessMimeTypeEnabled'],
        pulumi.decodeBool,
      ),
      invalidUserLists: pulumi.decodeOptionalInput(
        map['invalidUserLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsEncrypted: pulumi.decodeOptionalInput(
        map['kmsEncrypted'],
        pulumi.decodeBool,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      locationArn: pulumi.decodeOptionalInput(
        map['locationArn'],
        pulumi.decodeString,
      ),
      notificationPolicy: pulumi.decodeOptionalInput(
        map['notificationPolicy'],
        pulumi.decodeString,
      ),
      objectAcl: pulumi.decodeOptionalInput(
        map['objectAcl'],
        pulumi.decodeString,
      ),
      oplocksEnabled: pulumi.decodeOptionalInput(
        map['oplocksEnabled'],
        pulumi.decodeBool,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requesterPays: pulumi.decodeOptionalInput(
        map['requesterPays'],
        pulumi.decodeBool,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      smbAclEnabled: pulumi.decodeOptionalInput(
        map['smbAclEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validUserLists: pulumi.decodeOptionalInput(
        map['validUserLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcEndpointDnsName: pulumi.decodeOptionalInput(
        map['vpcEndpointDnsName'],
        pulumi.decodeString,
      ),
    );
  }
}
