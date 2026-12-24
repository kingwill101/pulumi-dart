// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_storage_config_storage_config_kinesis_firehose_config.dart';
import 'instance_storage_config_storage_config_kinesis_stream_config.dart';
import 'instance_storage_config_storage_config_kinesis_video_stream_config.dart';
import 'instance_storage_config_storage_config_s3_config.dart';

class const InstanceStorageConfigStorageConfig({
  /// A block that specifies the configuration of the Kinesis Firehose delivery stream. Documented below.
  final pulumi.Input<InstanceStorageConfigStorageConfigKinesisFirehoseConfig?>?
  kinesisFirehoseConfig,

  /// A block that specifies the configuration of the Kinesis data stream. Documented below.
  final pulumi.Input<InstanceStorageConfigStorageConfigKinesisStreamConfig?>?
  kinesisStreamConfig,

  /// A block that specifies the configuration of the Kinesis video stream. Documented below.
  final pulumi.Input<
    InstanceStorageConfigStorageConfigKinesisVideoStreamConfig?
  >?
  kinesisVideoStreamConfig,

  /// A block that specifies the configuration of S3 Bucket. Documented below.
  final pulumi.Input<InstanceStorageConfigStorageConfigS3Config?>? s3Config,

  /// A valid storage type. Valid Values: `S3` | `KINESIS_VIDEO_STREAM` | `KINESIS_STREAM` | `KINESIS_FIREHOSE`.
  required final pulumi.Input<String> storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesisFirehoseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStorageConfigStorageConfigKinesisFirehoseConfig,
            Map<String, dynamic>
          >(kinesisFirehoseConfig, (value) => value.toMap()),
      'kinesisStreamConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStorageConfigStorageConfigKinesisStreamConfig,
            Map<String, dynamic>
          >(kinesisStreamConfig, (value) => value.toMap()),
      'kinesisVideoStreamConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStorageConfigStorageConfigKinesisVideoStreamConfig,
            Map<String, dynamic>
          >(kinesisVideoStreamConfig, (value) => value.toMap()),
      's3Config':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStorageConfigStorageConfigS3Config,
            Map<String, dynamic>
          >(s3Config, (value) => value.toMap()),
      'storageType': storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesisFirehoseConfig: pulumi.decodeOptionalObjectInput(
        map['kinesisFirehoseConfig'],
        InstanceStorageConfigStorageConfigKinesisFirehoseConfig.fromMap,
      ),
      kinesisStreamConfig: pulumi.decodeOptionalObjectInput(
        map['kinesisStreamConfig'],
        InstanceStorageConfigStorageConfigKinesisStreamConfig.fromMap,
      ),
      kinesisVideoStreamConfig: pulumi.decodeOptionalObjectInput(
        map['kinesisVideoStreamConfig'],
        InstanceStorageConfigStorageConfigKinesisVideoStreamConfig.fromMap,
      ),
      s3Config: pulumi.decodeOptionalObjectInput(
        map['s3Config'],
        InstanceStorageConfigStorageConfigS3Config.fromMap,
      ),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
    );
  }
}
