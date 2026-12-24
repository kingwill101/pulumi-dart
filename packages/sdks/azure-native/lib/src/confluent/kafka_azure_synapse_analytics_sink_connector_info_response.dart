// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The partner connector type is KafkaAzureSynapseAnalyticsSink
class const KafkaAzureSynapseAnalyticsSinkConnectorInfoResponse({
  /// Kafka API Key
  final pulumi.Input<String?>? apiKey,

  /// Kafka API Key Secret
  final pulumi.Input<String?>? apiSecret,

  /// Kafka Auth Type
  final pulumi.Input<String?>? authType,

  /// Flush size
  final pulumi.Input<String?>? flushSize,

  /// Kafka Input Data Format Type
  final pulumi.Input<String?>? inputFormat,

  /// Maximum Tasks
  final pulumi.Input<String?>? maxTasks,

  /// Kafka Output Data Format Type
  final pulumi.Input<String?>? outputFormat,

  /// Partner Connector type.
  /// Expected value is 'KafkaAzureSynapseAnalyticsSink'.
  required final pulumi.Input<String> partnerConnectorType,

  /// Kafka Service Account Id
  final pulumi.Input<String?>? serviceAccountId,

  /// Time Interval
  final pulumi.Input<String?>? timeInterval,

  /// Kafka topics list
  final pulumi.Input<List<String>?>? topics,

  /// Kafka topics directory
  final pulumi.Input<String?>? topicsDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiSecret': ?apiSecret,
      'authType': ?authType,
      'flushSize': ?flushSize,
      'inputFormat': ?inputFormat,
      'maxTasks': ?maxTasks,
      'outputFormat': ?outputFormat,
      'partnerConnectorType': partnerConnectorType,
      'serviceAccountId': ?serviceAccountId,
      'timeInterval': ?timeInterval,
      'topics': ?topics,
      'topicsDir': ?topicsDir,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiSecret: pulumi.decodeOptionalInput(
        map['apiSecret'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      flushSize: pulumi.decodeOptionalInput(
        map['flushSize'],
        pulumi.decodeString,
      ),
      inputFormat: pulumi.decodeOptionalInput(
        map['inputFormat'],
        pulumi.decodeString,
      ),
      maxTasks: pulumi.decodeOptionalInput(
        map['maxTasks'],
        pulumi.decodeString,
      ),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      partnerConnectorType: pulumi.decodeInput(
        map['partnerConnectorType'],
        pulumi.decodeString,
      ),
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      timeInterval: pulumi.decodeOptionalInput(
        map['timeInterval'],
        pulumi.decodeString,
      ),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      topicsDir: pulumi.decodeOptionalInput(
        map['topicsDir'],
        pulumi.decodeString,
      ),
    );
  }
}
