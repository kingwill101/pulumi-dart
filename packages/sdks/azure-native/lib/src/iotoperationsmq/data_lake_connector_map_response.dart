// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delta_table_response.dart';

/// DataLake connector map route properties
class DataLakeConnectorMapResponse {
  /// Allowed latency for transferring data.
  final pulumi.Input<int> allowedLatencySecs;

  /// Client Id to use.
  final pulumi.Input<String> clientId;

  /// Maximum messages to send per Batch.
  final pulumi.Input<double> maxMessagesPerBatch;

  /// Message payload type.
  final pulumi.Input<String> messagePayloadType;

  /// Mqtt source topic.
  final pulumi.Input<String> mqttSourceTopic;

  /// Quality of Service.
  final pulumi.Input<int?>? qos;

  /// Delta table properties to use.
  final pulumi.Input<DeltaTableResponse> table;

  /// Creates a new [DataLakeConnectorMapResponse].
  /// [allowedLatencySecs] Allowed latency for transferring data.
  /// [clientId] Client Id to use.
  /// [maxMessagesPerBatch] Maximum messages to send per Batch.
  /// [messagePayloadType] Message payload type.
  /// [mqttSourceTopic] Mqtt source topic.
  /// [qos] Quality of Service.
  /// [table] Delta table properties to use.
  new({
    required this.allowedLatencySecs,
    required this.clientId,
    required this.maxMessagesPerBatch,
    required this.messagePayloadType,
    required this.mqttSourceTopic,
    pulumi.Input<int?>? qos,
    required this.table,
  }) : qos = qos ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedLatencySecs': allowedLatencySecs,
      'clientId': clientId,
      'maxMessagesPerBatch': maxMessagesPerBatch,
      'messagePayloadType': messagePayloadType,
      'mqttSourceTopic': mqttSourceTopic,
      'qos': ?qos,
      'table':
          pulumi.Input.mapInputValue<DeltaTableResponse, Map<String, dynamic>>(
            table,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedLatencySecs: pulumi.decodeInput(
        map['allowedLatencySecs'],
        pulumi.decodeInt,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      maxMessagesPerBatch: pulumi.decodeInput(
        map['maxMessagesPerBatch'],
        pulumi.decodeNumber,
      ),
      messagePayloadType: pulumi.decodeInput(
        map['messagePayloadType'],
        pulumi.decodeString,
      ),
      mqttSourceTopic: pulumi.decodeInput(
        map['mqttSourceTopic'],
        pulumi.decodeString,
      ),
      qos: pulumi.decodeOptionalInput(map['qos'], pulumi.decodeInt),
      table: pulumi.decodeObjectInput(map['table'], DeltaTableResponse.fromMap),
    );
  }
}
