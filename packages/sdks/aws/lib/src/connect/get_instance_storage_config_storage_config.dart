// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_storage_config_storage_config_kinesis_firehose_config.dart';
import 'get_instance_storage_config_storage_config_kinesis_stream_config.dart';
import 'get_instance_storage_config_storage_config_kinesis_video_stream_config.dart';
import 'get_instance_storage_config_storage_config_s3_config.dart';

class const GetInstanceStorageConfigStorageConfig({
  /// A block that specifies the configuration of the Kinesis Firehose delivery stream. Documented below.
  required final pulumi.Input<
    List<GetInstanceStorageConfigStorageConfigKinesisFirehoseConfig>
  >
  kinesisFirehoseConfigs,

  /// A block that specifies the configuration of the Kinesis data stream. Documented below.
  required final pulumi.Input<
    List<GetInstanceStorageConfigStorageConfigKinesisStreamConfig>
  >
  kinesisStreamConfigs,

  /// A block that specifies the configuration of the Kinesis video stream. Documented below.
  required final pulumi.Input<
    List<GetInstanceStorageConfigStorageConfigKinesisVideoStreamConfig>
  >
  kinesisVideoStreamConfigs,

  /// A block that specifies the configuration of S3 Bucket. Documented below.
  required final pulumi.Input<
    List<GetInstanceStorageConfigStorageConfigS3Config>
  >
  s3Configs,

  /// A valid storage type. Valid Values: `S3` | `KINESIS_VIDEO_STREAM` | `KINESIS_STREAM` | `KINESIS_FIREHOSE`.
  required final pulumi.Input<String> storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesisFirehoseConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstanceStorageConfigStorageConfigKinesisFirehoseConfig>,
            List<Map<String, dynamic>>
          >(
            kinesisFirehoseConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceStorageConfigStorageConfigKinesisFirehoseConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kinesisStreamConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstanceStorageConfigStorageConfigKinesisStreamConfig>,
            List<Map<String, dynamic>>
          >(
            kinesisStreamConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceStorageConfigStorageConfigKinesisStreamConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kinesisVideoStreamConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstanceStorageConfigStorageConfigKinesisVideoStreamConfig>,
            List<Map<String, dynamic>>
          >(
            kinesisVideoStreamConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceStorageConfigStorageConfigKinesisVideoStreamConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      's3Configs':
          pulumi.Input.mapInputValue<
            List<GetInstanceStorageConfigStorageConfigS3Config>,
            List<Map<String, dynamic>>
          >(
            s3Configs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceStorageConfigStorageConfigS3Config,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageType': storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesisFirehoseConfigs: pulumi.decodeInput(
        map['kinesisFirehoseConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceStorageConfigStorageConfigKinesisFirehoseConfig.fromMap,
        ),
      ),
      kinesisStreamConfigs: pulumi.decodeInput(
        map['kinesisStreamConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceStorageConfigStorageConfigKinesisStreamConfig.fromMap,
        ),
      ),
      kinesisVideoStreamConfigs: pulumi.decodeInput(
        map['kinesisVideoStreamConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceStorageConfigStorageConfigKinesisVideoStreamConfig.fromMap,
        ),
      ),
      s3Configs: pulumi.decodeInput(
        map['s3Configs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceStorageConfigStorageConfigS3Config.fromMap,
        ),
      ),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
    );
  }
}
