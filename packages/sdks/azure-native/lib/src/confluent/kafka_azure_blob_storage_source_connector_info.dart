// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The partner connector type is KafkaAzureBlobStorageSource
class const KafkaAzureBlobStorageSourceConnectorInfo({
  /// Kafka API Key
  final pulumi.Input<String?>? apiKey,

  /// Kafka API Secret
  final pulumi.Input<String?>? apiSecret,

  /// Kafka Auth Type
  final pulumi.Input<dynamic>? authType,

  /// Kafka Input Data Format Type
  final pulumi.Input<dynamic>? inputFormat,

  /// Maximum Tasks
  final pulumi.Input<String?>? maxTasks,

  /// Kafka Output Data Format Type
  final pulumi.Input<dynamic>? outputFormat,

  /// Partner Connector type.
  /// Expected value is 'KafkaAzureBlobStorageSource'.
  required final pulumi.Input<String> partnerConnectorType,

  /// Kafka Service Account Id
  final pulumi.Input<String?>? serviceAccountId,

  /// Kafka topics Regex pattern
  final pulumi.Input<String?>? topicRegex,

  /// Kafka topics directory
  final pulumi.Input<String?>? topicsDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiSecret': ?apiSecret,
      'authType': ?authType,
      'inputFormat': ?inputFormat,
      'maxTasks': ?maxTasks,
      'outputFormat': ?outputFormat,
      'partnerConnectorType': partnerConnectorType,
      'serviceAccountId': ?serviceAccountId,
      'topicRegex': ?topicRegex,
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
      authType: pulumi.decodeOptionalInput(map['authType'], (value) => value),
      inputFormat: pulumi.decodeOptionalInput(
        map['inputFormat'],
        (value) => value,
      ),
      maxTasks: pulumi.decodeOptionalInput(
        map['maxTasks'],
        pulumi.decodeString,
      ),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        (value) => value,
      ),
      partnerConnectorType: pulumi.decodeInput(
        map['partnerConnectorType'],
        pulumi.decodeString,
      ),
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      topicRegex: pulumi.decodeOptionalInput(
        map['topicRegex'],
        pulumi.decodeString,
      ),
      topicsDir: pulumi.decodeOptionalInput(
        map['topicsDir'],
        pulumi.decodeString,
      ),
    );
  }
}
