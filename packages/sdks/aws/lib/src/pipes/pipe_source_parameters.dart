// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_source_parameters_activemq_broker_parameters.dart';
import 'pipe_source_parameters_dynamodb_stream_parameters.dart';
import 'pipe_source_parameters_filter_criteria.dart';
import 'pipe_source_parameters_kinesis_stream_parameters.dart';
import 'pipe_source_parameters_managed_streaming_kafka_parameters.dart';
import 'pipe_source_parameters_rabbitmq_broker_parameters.dart';
import 'pipe_source_parameters_self_managed_kafka_parameters.dart';
import 'pipe_source_parameters_sqs_queue_parameters.dart';

class const PipeSourceParameters({
  /// Parameters for using an Active MQ broker as a source. See `activemqBrokerParameters` Block for details.
  final pulumi.Input<PipeSourceParametersActivemqBrokerParameters?>?
  activemqBrokerParameters,

  /// Parameters for using a DynamoDB stream as a source. See `dynamodbStreamParameters` Block for details.
  final pulumi.Input<PipeSourceParametersDynamodbStreamParameters?>?
  dynamodbStreamParameters,

  /// Collection of event patterns used to [filter events](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-event-filtering.html). See `filterCriteria` Block for details.
  final pulumi.Input<PipeSourceParametersFilterCriteria?>? filterCriteria,

  /// Parameters for using a Kinesis stream as a source. See `source_parameters.kinesis_stream_parameters` Block for details.
  final pulumi.Input<PipeSourceParametersKinesisStreamParameters?>?
  kinesisStreamParameters,

  /// Parameters for using an MSK stream as a source. See `managedStreamingKafkaParameters` Block for details.
  final pulumi.Input<PipeSourceParametersManagedStreamingKafkaParameters?>?
  managedStreamingKafkaParameters,

  /// Parameters for using a Rabbit MQ broker as a source. See `rabbitmqBrokerParameters` Block for details.
  final pulumi.Input<PipeSourceParametersRabbitmqBrokerParameters?>?
  rabbitmqBrokerParameters,

  /// Parameters for using a self-managed Apache Kafka stream as a source. See `selfManagedKafkaParameters` Block for details.
  final pulumi.Input<PipeSourceParametersSelfManagedKafkaParameters?>?
  selfManagedKafkaParameters,

  /// Parameters for using an Amazon SQS stream as a source. See `source_parameters.sqs_queue_parameters` Block for details.
  final pulumi.Input<PipeSourceParametersSqsQueueParameters?>?
  sqsQueueParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activemqBrokerParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersActivemqBrokerParameters,
            Map<String, dynamic>
          >(activemqBrokerParameters, (value) => value.toMap()),
      'dynamodbStreamParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersDynamodbStreamParameters,
            Map<String, dynamic>
          >(dynamodbStreamParameters, (value) => value.toMap()),
      'filterCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersFilterCriteria,
            Map<String, dynamic>
          >(filterCriteria, (value) => value.toMap()),
      'kinesisStreamParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersKinesisStreamParameters,
            Map<String, dynamic>
          >(kinesisStreamParameters, (value) => value.toMap()),
      'managedStreamingKafkaParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersManagedStreamingKafkaParameters,
            Map<String, dynamic>
          >(managedStreamingKafkaParameters, (value) => value.toMap()),
      'rabbitmqBrokerParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersRabbitmqBrokerParameters,
            Map<String, dynamic>
          >(rabbitmqBrokerParameters, (value) => value.toMap()),
      'selfManagedKafkaParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersSelfManagedKafkaParameters,
            Map<String, dynamic>
          >(selfManagedKafkaParameters, (value) => value.toMap()),
      'sqsQueueParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersSqsQueueParameters,
            Map<String, dynamic>
          >(sqsQueueParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activemqBrokerParameters: pulumi.decodeOptionalObjectInput(
        map['activemqBrokerParameters'],
        PipeSourceParametersActivemqBrokerParameters.fromMap,
      ),
      dynamodbStreamParameters: pulumi.decodeOptionalObjectInput(
        map['dynamodbStreamParameters'],
        PipeSourceParametersDynamodbStreamParameters.fromMap,
      ),
      filterCriteria: pulumi.decodeOptionalObjectInput(
        map['filterCriteria'],
        PipeSourceParametersFilterCriteria.fromMap,
      ),
      kinesisStreamParameters: pulumi.decodeOptionalObjectInput(
        map['kinesisStreamParameters'],
        PipeSourceParametersKinesisStreamParameters.fromMap,
      ),
      managedStreamingKafkaParameters: pulumi.decodeOptionalObjectInput(
        map['managedStreamingKafkaParameters'],
        PipeSourceParametersManagedStreamingKafkaParameters.fromMap,
      ),
      rabbitmqBrokerParameters: pulumi.decodeOptionalObjectInput(
        map['rabbitmqBrokerParameters'],
        PipeSourceParametersRabbitmqBrokerParameters.fromMap,
      ),
      selfManagedKafkaParameters: pulumi.decodeOptionalObjectInput(
        map['selfManagedKafkaParameters'],
        PipeSourceParametersSelfManagedKafkaParameters.fromMap,
      ),
      sqsQueueParameters: pulumi.decodeOptionalObjectInput(
        map['sqsQueueParameters'],
        PipeSourceParametersSqsQueueParameters.fromMap,
      ),
    );
  }
}
