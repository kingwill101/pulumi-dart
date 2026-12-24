// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_storage_config_storage_config_s3_config_encryption_config.dart';

class const GetInstanceStorageConfigStorageConfigS3Config({
  /// The S3 bucket name.
  required final pulumi.Input<String> bucketName,

  /// The S3 bucket prefix.
  required final pulumi.Input<String> bucketPrefix,

  /// The encryption configuration. Documented below.
  required final pulumi.Input<
    List<GetInstanceStorageConfigStorageConfigS3ConfigEncryptionConfig>
  >
  encryptionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefix': bucketPrefix,
      'encryptionConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstanceStorageConfigStorageConfigS3ConfigEncryptionConfig>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceStorageConfigStorageConfigS3ConfigEncryptionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      encryptionConfigs: pulumi.decodeInput(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceStorageConfigStorageConfigS3ConfigEncryptionConfig.fromMap,
        ),
      ),
    );
  }
}
