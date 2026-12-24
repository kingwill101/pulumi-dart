// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_event_bus_dead_letter_config.dart';
import 'get_event_bus_log_config.dart';

/// Result data returned by getEventBus.
class const GetEventBusResult({
  /// The ARN of the SQS queue specified as the target for the dead-letter queue.
  final String? arn,

  /// Configuration details of the Amazon SQS queue for EventBridge to use as a dead-letter queue (DLQ). This block has the following arguments:
  final List<GetEventBusDeadLetterConfig>? deadLetterConfigs,

  /// Event bus description.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Identifier of the AWS KMS customer managed key for EventBridge to use to encrypt events on this event bus, if one has been specified.
  final String? kmsKeyIdentifier,

  /// Block for logging configuration settings for the event bus.
  final List<GetEventBusLogConfig>? logConfigs,
  final String? name,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deadLetterConfigs': ?switch (deadLetterConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEventBusDeadLetterConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'id': ?id,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'logConfigs': ?switch (logConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEventBusLogConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      deadLetterConfigs: pulumi.decodeOptional(
        map['deadLetterConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetEventBusDeadLetterConfig.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyIdentifier: pulumi.decodeOptional(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      logConfigs: pulumi.decodeOptional(
        map['logConfigs'],
        (value) => pulumi.decodeObjectList(value, GetEventBusLogConfig.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
