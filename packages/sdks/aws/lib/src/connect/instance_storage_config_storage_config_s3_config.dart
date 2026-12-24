// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_storage_config_storage_config_s3_config_encryption_config.dart';

class const InstanceStorageConfigStorageConfigS3Config({
  /// The S3 bucket name.
  required final pulumi.Input<String> bucketName,

  /// The S3 bucket prefix.
  required final pulumi.Input<String> bucketPrefix,

  /// The encryption configuration. Documented below.
  final pulumi.Input<
    InstanceStorageConfigStorageConfigS3ConfigEncryptionConfig?
  >?
  encryptionConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefix': bucketPrefix,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStorageConfigStorageConfigS3ConfigEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        InstanceStorageConfigStorageConfigS3ConfigEncryptionConfig.fromMap,
      ),
    );
  }
}
