// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_stream_delivery_resources_resource_kinesis_content_configuration.dart';

class const AgentcoreMemoryStreamDeliveryResourcesResourceKinesis({
  /// Content configurations for stream delivery. See `contentConfiguration` Block below.
  required final pulumi.Input<
    AgentcoreMemoryStreamDeliveryResourcesResourceKinesisContentConfiguration
  >
  contentConfiguration,

  /// ARN of the Kinesis Data Stream.
  required final pulumi.Input<String> dataStreamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentConfiguration':
          pulumi.Input.mapInputValue<
            AgentcoreMemoryStreamDeliveryResourcesResourceKinesisContentConfiguration,
            Map<String, dynamic>
          >(contentConfiguration, (value) => value.toMap()),
      'dataStreamArn': dataStreamArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentConfiguration: pulumi.decodeObjectInput(
        map['contentConfiguration'],
        AgentcoreMemoryStreamDeliveryResourcesResourceKinesisContentConfiguration
            .fromMap,
      ),
      dataStreamArn: pulumi.decodeInput(
        map['dataStreamArn'],
        pulumi.decodeString,
      ),
    );
  }
}
