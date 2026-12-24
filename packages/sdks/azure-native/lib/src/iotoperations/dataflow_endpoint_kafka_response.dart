// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_endpoint_kafka_authentication_response.dart';
import 'dataflow_endpoint_kafka_batching_response.dart';
import 'tls_properties_response.dart';

/// Kafka endpoint properties
class DataflowEndpointKafkaResponse {
  /// Authentication configuration. NOTE - only authentication property is allowed per entry.
  final pulumi.Input<DataflowEndpointKafkaAuthenticationResponse>
  authentication;

  /// Batching configuration.
  final pulumi.Input<DataflowEndpointKafkaBatchingResponse?>? batching;

  /// Cloud event mapping config.
  final pulumi.Input<String?>? cloudEventAttributes;

  /// Compression. Can be none, gzip, lz4, or snappy. No effect if the endpoint is used as a source.
  final pulumi.Input<String?>? compression;

  /// Consumer group ID.
  final pulumi.Input<String?>? consumerGroupId;

  /// Copy Broker properties. No effect if the endpoint is used as a source or if the dataflow doesn't have an Broker source.
  final pulumi.Input<String?>? copyMqttProperties;

  /// Kafka endpoint host.
  final pulumi.Input<String> host;

  /// Kafka acks. Can be all, one, or zero. No effect if the endpoint is used as a source.
  final pulumi.Input<String?>? kafkaAcks;

  /// Partition handling strategy. Can be default or static. No effect if the endpoint is used as a source.
  final pulumi.Input<String?>? partitionStrategy;

  /// TLS configuration.
  final pulumi.Input<TlsPropertiesResponse?>? tls;

  /// Creates a new [DataflowEndpointKafkaResponse].
  /// [authentication] Authentication configuration. NOTE - only authentication property is allowed per entry.
  /// [batching] Batching configuration.
  /// [cloudEventAttributes] Cloud event mapping config.
  /// [compression] Compression. Can be none, gzip, lz4, or snappy. No effect if the endpoint is used as a source.
  /// [consumerGroupId] Consumer group ID.
  /// [copyMqttProperties] Copy Broker properties. No effect if the endpoint is used as a source or if the dataflow doesn't have an Broker source.
  /// [host] Kafka endpoint host.
  /// [kafkaAcks] Kafka acks. Can be all, one, or zero. No effect if the endpoint is used as a source.
  /// [partitionStrategy] Partition handling strategy. Can be default or static. No effect if the endpoint is used as a source.
  /// [tls] TLS configuration.
  new({
    required this.authentication,
    this.batching,
    this.cloudEventAttributes,
    pulumi.Input<String?>? compression,
    this.consumerGroupId,
    pulumi.Input<String?>? copyMqttProperties,
    required this.host,
    pulumi.Input<String?>? kafkaAcks,
    pulumi.Input<String?>? partitionStrategy,
    this.tls,
  }) : compression = compression ?? pulumi.Input.fromValue('None'),
       copyMqttProperties =
           copyMqttProperties ?? pulumi.Input.fromValue('Enabled'),
       kafkaAcks = kafkaAcks ?? pulumi.Input.fromValue('All'),
       partitionStrategy =
           partitionStrategy ?? pulumi.Input.fromValue('Default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            DataflowEndpointKafkaAuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'batching':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointKafkaBatchingResponse,
            Map<String, dynamic>
          >(batching, (value) => value.toMap()),
      'cloudEventAttributes': ?cloudEventAttributes,
      'compression': ?compression,
      'consumerGroupId': ?consumerGroupId,
      'copyMqttProperties': ?copyMqttProperties,
      'host': host,
      'kafkaAcks': ?kafkaAcks,
      'partitionStrategy': ?partitionStrategy,
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            TlsPropertiesResponse,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        DataflowEndpointKafkaAuthenticationResponse.fromMap,
      ),
      batching: pulumi.decodeOptionalObjectInput(
        map['batching'],
        DataflowEndpointKafkaBatchingResponse.fromMap,
      ),
      cloudEventAttributes: pulumi.decodeOptionalInput(
        map['cloudEventAttributes'],
        pulumi.decodeString,
      ),
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      consumerGroupId: pulumi.decodeOptionalInput(
        map['consumerGroupId'],
        pulumi.decodeString,
      ),
      copyMqttProperties: pulumi.decodeOptionalInput(
        map['copyMqttProperties'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      kafkaAcks: pulumi.decodeOptionalInput(
        map['kafkaAcks'],
        pulumi.decodeString,
      ),
      partitionStrategy: pulumi.decodeOptionalInput(
        map['partitionStrategy'],
        pulumi.decodeString,
      ),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        TlsPropertiesResponse.fromMap,
      ),
    );
  }
}
