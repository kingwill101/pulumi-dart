// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTaskDefinitionVolumeS3filesVolumeConfiguration({
  /// Full ARN of the S3 Files access point used.
  required final pulumi.Input<String> accessPointArn,

  /// Full ARN of the S3 Files file system mounted.
  required final pulumi.Input<String> fileSystemArn,

  /// Directory within the Amazon S3 Files file system to mount as the root directory.
  required final pulumi.Input<String> rootDirectory,

  /// Port used for sending encrypted data between the ECS host and the S3 Files file system.
  required final pulumi.Input<int> transitEncryptionPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointArn': accessPointArn,
      'fileSystemArn': fileSystemArn,
      'rootDirectory': rootDirectory,
      'transitEncryptionPort': transitEncryptionPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointArn: pulumi.decodeInput(
        map['accessPointArn'],
        pulumi.decodeString,
      ),
      fileSystemArn: pulumi.decodeInput(
        map['fileSystemArn'],
        pulumi.decodeString,
      ),
      rootDirectory: pulumi.decodeInput(
        map['rootDirectory'],
        pulumi.decodeString,
      ),
      transitEncryptionPort: pulumi.decodeInput(
        map['transitEncryptionPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
