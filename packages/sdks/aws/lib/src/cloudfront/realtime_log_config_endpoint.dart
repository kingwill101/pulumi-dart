// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'realtime_log_config_endpoint_kinesis_stream_config.dart';

class const RealtimeLogConfigEndpoint({
  /// The Amazon Kinesis data stream configuration.
  required final pulumi.Input<RealtimeLogConfigEndpointKinesisStreamConfig>
  kinesisStreamConfig,

  /// The type of data stream where real-time log data is sent. The only valid value is `Kinesis`.
  required final pulumi.Input<String> streamType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesisStreamConfig':
          pulumi.Input.mapInputValue<
            RealtimeLogConfigEndpointKinesisStreamConfig,
            Map<String, dynamic>
          >(kinesisStreamConfig, (value) => value.toMap()),
      'streamType': streamType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesisStreamConfig: pulumi.decodeObjectInput(
        map['kinesisStreamConfig'],
        RealtimeLogConfigEndpointKinesisStreamConfig.fromMap,
      ),
      streamType: pulumi.decodeInput(map['streamType'], pulumi.decodeString),
    );
  }
}
