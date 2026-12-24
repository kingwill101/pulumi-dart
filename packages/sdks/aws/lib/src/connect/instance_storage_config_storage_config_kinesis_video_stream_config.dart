// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_storage_config_storage_config_kinesis_video_stream_config_encryption_config.dart';

class const InstanceStorageConfigStorageConfigKinesisVideoStreamConfig({
  /// The encryption configuration. Documented below.
  required final pulumi.Input<
    InstanceStorageConfigStorageConfigKinesisVideoStreamConfigEncryptionConfig
  >
  encryptionConfig,

  /// The prefix of the video stream. Minimum length of `1`. Maximum length of `128`. When read from the state, the value returned is `&lt;prefix&gt;-connect-&lt;connect_instance_alias&gt;-contact-` since the API appends additional details to the `prefix`.
  required final pulumi.Input<String> prefix,

  /// The number of hours data is retained in the stream. Kinesis Video Streams retains the data in a data store that is associated with the stream. Minimum value of `0`. Maximum value of `87600`. A value of `0`, indicates that the stream does not persist data.
  required final pulumi.Input<int> retentionPeriodHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfig':
          pulumi.Input.mapInputValue<
            InstanceStorageConfigStorageConfigKinesisVideoStreamConfigEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'prefix': prefix,
      'retentionPeriodHours': retentionPeriodHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfig: pulumi.decodeObjectInput(
        map['encryptionConfig'],
        InstanceStorageConfigStorageConfigKinesisVideoStreamConfigEncryptionConfig
            .fromMap,
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      retentionPeriodHours: pulumi.decodeInput(
        map['retentionPeriodHours'],
        pulumi.decodeInt,
      ),
    );
  }
}
