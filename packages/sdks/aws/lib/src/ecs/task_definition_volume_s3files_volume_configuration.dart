// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskDefinitionVolumeS3filesVolumeConfiguration({
  /// Full ARN of the S3 Files access point to use. If configured, `rootDirectory` must either be omitted or set to `"/"`.
  final pulumi.Input<String?>? accessPointArn,

  /// Full ARN of the S3 Files file system to mount.
  required final pulumi.Input<String> fileSystemArn,

  /// Directory within the Amazon S3 Files file system to mount as the root directory.
  final pulumi.Input<String?>? rootDirectory,

  /// Port to use for sending encrypted data between the ECS host and the S3 Files file system.
  final pulumi.Input<int?>? transitEncryptionPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointArn': ?accessPointArn,
      'fileSystemArn': fileSystemArn,
      'rootDirectory': ?rootDirectory,
      'transitEncryptionPort': ?transitEncryptionPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointArn: pulumi.decodeOptionalInput(
        map['accessPointArn'],
        pulumi.decodeString,
      ),
      fileSystemArn: pulumi.decodeInput(
        map['fileSystemArn'],
        pulumi.decodeString,
      ),
      rootDirectory: pulumi.decodeOptionalInput(
        map['rootDirectory'],
        pulumi.decodeString,
      ),
      transitEncryptionPort: pulumi.decodeOptionalInput(
        map['transitEncryptionPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
