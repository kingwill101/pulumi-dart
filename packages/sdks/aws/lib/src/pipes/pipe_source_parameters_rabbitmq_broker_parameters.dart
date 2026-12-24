// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_source_parameters_rabbitmq_broker_parameters_credentials.dart';

class const PipeSourceParametersRabbitmqBrokerParameters({
  /// Maximum number of records to include in each batch. Maximum value of 10000.
  final pulumi.Input<int?>? batchSize,

  /// Credentials needed to access the resource. See `source_parameters.rabbitmq_broker_parameters.credentials` Block for details.
  required final pulumi.Input<
    PipeSourceParametersRabbitmqBrokerParametersCredentials
  >
  credentials,

  /// Maximum length of a time to wait for events. Maximum value of 300.
  final pulumi.Input<int?>? maximumBatchingWindowInSeconds,

  /// Name of the destination queue to consume. Maximum length of 1000.
  required final pulumi.Input<String> queueName,

  /// Name of the virtual host associated with the source broker. Maximum length of 200.
  final pulumi.Input<String?>? virtualHost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': ?batchSize,
      'credentials':
          pulumi.Input.mapInputValue<
            PipeSourceParametersRabbitmqBrokerParametersCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'maximumBatchingWindowInSeconds': ?maximumBatchingWindowInSeconds,
      'queueName': queueName,
      'virtualHost': ?virtualHost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      credentials: pulumi.decodeObjectInput(
        map['credentials'],
        PipeSourceParametersRabbitmqBrokerParametersCredentials.fromMap,
      ),
      maximumBatchingWindowInSeconds: pulumi.decodeOptionalInput(
        map['maximumBatchingWindowInSeconds'],
        pulumi.decodeInt,
      ),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
      virtualHost: pulumi.decodeOptionalInput(
        map['virtualHost'],
        pulumi.decodeString,
      ),
    );
  }
}
