// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFilesFileSystem.
class const GetFilesFileSystemResult({
  /// ARN of the file system.
  final String? arn,

  /// S3 bucket ARN.
  final String? bucket,

  /// Creation time.
  final String? creationTime,
  final String? id,

  /// KMS key ID for encryption.
  final String? kmsKeyId,

  /// File system name.
  final String? name,

  /// AWS account ID of the owner.
  final String? ownerId,

  /// S3 bucket prefix.
  final String? prefix,
  final String? region,

  /// IAM role ARN for S3 access.
  final String? roleArn,

  /// File system status.
  final String? status,

  /// Status message.
  final String? statusMessage,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bucket': ?bucket,
      'creationTime': ?creationTime,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'ownerId': ?ownerId,
      'prefix': ?prefix,
      'region': ?region,
      'roleArn': ?roleArn,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
