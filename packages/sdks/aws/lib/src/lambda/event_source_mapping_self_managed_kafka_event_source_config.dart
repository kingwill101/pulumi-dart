// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_source_mapping_self_managed_kafka_event_source_config_schema_registry_config.dart';

class const EventSourceMappingSelfManagedKafkaEventSourceConfig({
  /// Kafka consumer group ID between 1 and 200 characters for use when creating this event source mapping. If one is not specified, this value will be automatically generated. See [SelfManagedKafkaEventSourceConfig Syntax](https://docs.aws.amazon.com/lambda/latest/dg/API_SelfManagedKafkaEventSourceConfig.html).
  final pulumi.Input<String?>? consumerGroupId,

  /// Block for a Kafka schema registry setting. See below.
  final pulumi.Input<
    EventSourceMappingSelfManagedKafkaEventSourceConfigSchemaRegistryConfig?
  >?
  schemaRegistryConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroupId': ?consumerGroupId,
      'schemaRegistryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingSelfManagedKafkaEventSourceConfigSchemaRegistryConfig,
            Map<String, dynamic>
          >(schemaRegistryConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroupId: pulumi.decodeOptionalInput(
        map['consumerGroupId'],
        pulumi.decodeString,
      ),
      schemaRegistryConfig: pulumi.decodeOptionalObjectInput(
        map['schemaRegistryConfig'],
        EventSourceMappingSelfManagedKafkaEventSourceConfigSchemaRegistryConfig
            .fromMap,
      ),
    );
  }
}
