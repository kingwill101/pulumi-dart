// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_queues_result_consumer.dart';
import 'get_queues_result_producer.dart';
import 'get_queues_result_settings.dart';

class const GetQueuesResult({
  required final pulumi.Input<List<GetQueuesResultConsumer>> consumers,
  required final pulumi.Input<double> consumersTotalCount,
  required final pulumi.Input<String> createdOn,
  required final pulumi.Input<String> id,

  /// Available values: "eu", "us", "fedramp".
  required final pulumi.Input<String> jurisdiction,
  required final pulumi.Input<String> modifiedOn,
  required final pulumi.Input<List<GetQueuesResultProducer>> producers,
  required final pulumi.Input<double> producersTotalCount,
  required final pulumi.Input<String> queueId,
  required final pulumi.Input<String> queueName,
  required final pulumi.Input<GetQueuesResultSettings> settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          pulumi.Input.mapInputValue<
            List<GetQueuesResultConsumer>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<
                  GetQueuesResultConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'consumersTotalCount': consumersTotalCount,
      'createdOn': createdOn,
      'id': id,
      'jurisdiction': jurisdiction,
      'modifiedOn': modifiedOn,
      'producers':
          pulumi.Input.mapInputValue<
            List<GetQueuesResultProducer>,
            List<Map<String, dynamic>>
          >(
            producers,
            (value) =>
                pulumi.Input.encodeList<
                  GetQueuesResultProducer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'producersTotalCount': producersTotalCount,
      'queueId': queueId,
      'queueName': queueName,
      'settings':
          pulumi.Input.mapInputValue<
            GetQueuesResultSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumers: pulumi.decodeInput(
        map['consumers'],
        (value) =>
            pulumi.decodeObjectList(value, GetQueuesResultConsumer.fromMap),
      ),
      consumersTotalCount: pulumi.decodeInput(
        map['consumersTotalCount'],
        pulumi.decodeNumber,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      jurisdiction: pulumi.decodeInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      producers: pulumi.decodeInput(
        map['producers'],
        (value) =>
            pulumi.decodeObjectList(value, GetQueuesResultProducer.fromMap),
      ),
      producersTotalCount: pulumi.decodeInput(
        map['producersTotalCount'],
        pulumi.decodeNumber,
      ),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        GetQueuesResultSettings.fromMap,
      ),
    );
  }
}
