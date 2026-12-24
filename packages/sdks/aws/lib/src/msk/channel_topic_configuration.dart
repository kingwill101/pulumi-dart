// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_topic_configuration_record_converter.dart';
import 'channel_topic_configuration_record_schema.dart';

class const ChannelTopicConfiguration({
  /// Configuration that controls how Apache Kafka record values are deserialized for the destination. See `recordConverter` Block below.
  required final pulumi.Input<ChannelTopicConfigurationRecordConverter>
  recordConverter,

  /// Schema used to validate records when the value converter requires one. See `recordSchema` Block below.
  final pulumi.Input<ChannelTopicConfigurationRecordSchema?>? recordSchema,

  /// ARN that uniquely identifies the topic.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordConverter':
          pulumi.Input.mapInputValue<
            ChannelTopicConfigurationRecordConverter,
            Map<String, dynamic>
          >(recordConverter, (value) => value.toMap()),
      'recordSchema':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelTopicConfigurationRecordSchema,
            Map<String, dynamic>
          >(recordSchema, (value) => value.toMap()),
      'topicArn': topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordConverter: pulumi.decodeObjectInput(
        map['recordConverter'],
        ChannelTopicConfigurationRecordConverter.fromMap,
      ),
      recordSchema: pulumi.decodeOptionalObjectInput(
        map['recordSchema'],
        ChannelTopicConfigurationRecordSchema.fromMap,
      ),
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
    );
  }
}
