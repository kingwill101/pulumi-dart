// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_realtime_log_config_endpoint_kinesis_stream_config.dart';

class const GetRealtimeLogConfigEndpoint({
  /// (Required) Amazon Kinesis data stream configuration.
  required final pulumi.Input<
    List<GetRealtimeLogConfigEndpointKinesisStreamConfig>
  >
  kinesisStreamConfigs,

  /// (Required) Type of data stream where real-time log data is sent. The only valid value is `Kinesis`.
  required final pulumi.Input<String> streamType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesisStreamConfigs':
          pulumi.Input.mapInputValue<
            List<GetRealtimeLogConfigEndpointKinesisStreamConfig>,
            List<Map<String, dynamic>>
          >(
            kinesisStreamConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetRealtimeLogConfigEndpointKinesisStreamConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'streamType': streamType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesisStreamConfigs: pulumi.decodeInput(
        map['kinesisStreamConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRealtimeLogConfigEndpointKinesisStreamConfig.fromMap,
        ),
      ),
      streamType: pulumi.decodeInput(map['streamType'], pulumi.decodeString),
    );
  }
}
