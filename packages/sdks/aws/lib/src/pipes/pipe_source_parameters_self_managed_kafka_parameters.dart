// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_source_parameters_self_managed_kafka_parameters_credentials.dart';
import 'pipe_source_parameters_self_managed_kafka_parameters_vpc.dart';

class const PipeSourceParametersSelfManagedKafkaParameters({
  /// Array of server URLs. Maximum number of 2 items, each of maximum length 300.
  final pulumi.Input<List<String>?>? additionalBootstrapServers,

  /// Maximum number of records to include in each batch. Maximum value of 10000.
  final pulumi.Input<int?>? batchSize,

  /// Name of the destination queue to consume. Maximum value of 200.
  final pulumi.Input<String?>? consumerGroupId,

  /// Credentials needed to access the resource. See `source_parameters.self_managed_kafka_parameters.credentials` Block for details.
  final pulumi.Input<
    PipeSourceParametersSelfManagedKafkaParametersCredentials?
  >?
  credentials,

  /// Maximum length of a time to wait for events. Maximum value of 300.
  final pulumi.Input<int?>? maximumBatchingWindowInSeconds,

  /// ARN of the Secrets Manager secret used for certification.
  final pulumi.Input<String?>? serverRootCaCertificate,

  /// Position in a stream from which to start reading. Valid values: TRIM_HORIZON, LATEST.
  final pulumi.Input<String?>? startingPosition,

  /// Name of the topic that the pipe will read from. Maximum length of 249.
  required final pulumi.Input<String> topicName,

  /// VPC subnets and security groups for the stream, and whether a public IP address is to be used. See `vpc` Block for details.
  final pulumi.Input<PipeSourceParametersSelfManagedKafkaParametersVpc?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalBootstrapServers': ?additionalBootstrapServers,
      'batchSize': ?batchSize,
      'consumerGroupId': ?consumerGroupId,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersSelfManagedKafkaParametersCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'maximumBatchingWindowInSeconds': ?maximumBatchingWindowInSeconds,
      'serverRootCaCertificate': ?serverRootCaCertificate,
      'startingPosition': ?startingPosition,
      'topicName': topicName,
      'vpc':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersSelfManagedKafkaParametersVpc,
            Map<String, dynamic>
          >(vpc, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalBootstrapServers: pulumi.decodeOptionalInput(
        map['additionalBootstrapServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      consumerGroupId: pulumi.decodeOptionalInput(
        map['consumerGroupId'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        PipeSourceParametersSelfManagedKafkaParametersCredentials.fromMap,
      ),
      maximumBatchingWindowInSeconds: pulumi.decodeOptionalInput(
        map['maximumBatchingWindowInSeconds'],
        pulumi.decodeInt,
      ),
      serverRootCaCertificate: pulumi.decodeOptionalInput(
        map['serverRootCaCertificate'],
        pulumi.decodeString,
      ),
      startingPosition: pulumi.decodeOptionalInput(
        map['startingPosition'],
        pulumi.decodeString,
      ),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
      vpc: pulumi.decodeOptionalObjectInput(
        map['vpc'],
        PipeSourceParametersSelfManagedKafkaParametersVpc.fromMap,
      ),
    );
  }
}
