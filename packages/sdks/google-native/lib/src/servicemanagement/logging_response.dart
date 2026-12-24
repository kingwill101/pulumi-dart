// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_destination_response.dart';

/// Logging configuration of the service. The following example shows how to configure logs to be sent to the producer and consumer projects. In the example, the `activity_history` log is sent to both the producer and consumer projects, whereas the `purchase_history` log is only sent to the producer project. monitored_resources: - type: library.googleapis.com/branch labels: - key: /city description: The city where the library branch is located in. - key: /name description: The name of the branch. logs: - name: activity_history labels: - key: /customer_id - name: purchase_history logging: producer_destinations: - monitored_resource: library.googleapis.com/branch logs: - activity_history - purchase_history consumer_destinations: - monitored_resource: library.googleapis.com/branch logs: - activity_history
class const LoggingResponse({
  /// Logging configurations for sending logs to the consumer project. There can be multiple consumer destinations, each one must have a different monitored resource type. A log can be used in at most one consumer destination.
  required final pulumi.Input<List<LoggingDestinationResponse>>
  consumerDestinations,

  /// Logging configurations for sending logs to the producer project. There can be multiple producer destinations, each one must have a different monitored resource type. A log can be used in at most one producer destination.
  required final pulumi.Input<List<LoggingDestinationResponse>>
  producerDestinations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerDestinations':
          pulumi.Input.mapInputValue<
            List<LoggingDestinationResponse>,
            List<Map<String, dynamic>>
          >(
            consumerDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  LoggingDestinationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'producerDestinations':
          pulumi.Input.mapInputValue<
            List<LoggingDestinationResponse>,
            List<Map<String, dynamic>>
          >(
            producerDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  LoggingDestinationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerDestinations: pulumi.decodeInput(
        map['consumerDestinations'],
        (value) =>
            pulumi.decodeObjectList(value, LoggingDestinationResponse.fromMap),
      ),
      producerDestinations: pulumi.decodeInput(
        map['producerDestinations'],
        (value) =>
            pulumi.decodeObjectList(value, LoggingDestinationResponse.fromMap),
      ),
    );
  }
}
