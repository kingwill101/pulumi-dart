// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFilesFileSystemsFileSystem({
  /// ARN of the file system.
  required final pulumi.Input<String> arn,

  /// S3 bucket ARN.
  required final pulumi.Input<String> bucket,

  /// Creation time.
  required final pulumi.Input<String> creationTime,

  /// Identifier of the file system.
  required final pulumi.Input<String> id,

  /// KMS key ID for encryption.
  required final pulumi.Input<String> kmsKeyId,

  /// File system name.
  required final pulumi.Input<String> name,

  /// AWS account ID of the owner.
  required final pulumi.Input<String> ownerId,

  /// IAM role ARN for S3 access.
  required final pulumi.Input<String> roleArn,

  /// File system status.
  required final pulumi.Input<String> status,

  /// Status message.
  required final pulumi.Input<String> statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'bucket': bucket,
      'creationTime': creationTime,
      'id': id,
      'kmsKeyId': kmsKeyId,
      'name': name,
      'ownerId': ownerId,
      'roleArn': roleArn,
      'status': status,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeInput(map['ownerId'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
