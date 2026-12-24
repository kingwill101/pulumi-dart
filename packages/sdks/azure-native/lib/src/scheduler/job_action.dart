// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_request.dart';
import 'job_action_type.dart';
import 'job_error_action.dart';
import 'retry_policy.dart';
import 'service_bus_queue_message.dart';
import 'service_bus_topic_message.dart';
import 'storage_queue_message.dart';

class const JobAction({
  /// Gets or sets the error action.
  final pulumi.Input<JobErrorAction?>? errorAction,

  /// Gets or sets the storage queue message.
  final pulumi.Input<StorageQueueMessage?>? queueMessage,

  /// Gets or sets the http requests.
  final pulumi.Input<HttpRequest?>? request,

  /// Gets or sets the retry policy.
  final pulumi.Input<RetryPolicy?>? retryPolicy,

  /// Gets or sets the service bus queue message.
  final pulumi.Input<ServiceBusQueueMessage?>? serviceBusQueueMessage,

  /// Gets or sets the service bus topic message.
  final pulumi.Input<ServiceBusTopicMessage?>? serviceBusTopicMessage,

  /// Gets or sets the job action type.
  final pulumi.Input<JobActionType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorAction':
          ?pulumi.Input.mapOptionalInputValue<
            JobErrorAction,
            Map<String, dynamic>
          >(errorAction, (value) => value.toMap()),
      'queueMessage':
          ?pulumi.Input.mapOptionalInputValue<
            StorageQueueMessage,
            Map<String, dynamic>
          >(queueMessage, (value) => value.toMap()),
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRequest,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'serviceBusQueueMessage':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusQueueMessage,
            Map<String, dynamic>
          >(serviceBusQueueMessage, (value) => value.toMap()),
      'serviceBusTopicMessage':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusTopicMessage,
            Map<String, dynamic>
          >(serviceBusTopicMessage, (value) => value.toMap()),
      'type': ?pulumi.Input.mapOptionalInputValue<JobActionType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorAction: pulumi.decodeOptionalObjectInput(
        map['errorAction'],
        JobErrorAction.fromMap,
      ),
      queueMessage: pulumi.decodeOptionalObjectInput(
        map['queueMessage'],
        StorageQueueMessage.fromMap,
      ),
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        HttpRequest.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicy.fromMap,
      ),
      serviceBusQueueMessage: pulumi.decodeOptionalObjectInput(
        map['serviceBusQueueMessage'],
        ServiceBusQueueMessage.fromMap,
      ),
      serviceBusTopicMessage: pulumi.decodeOptionalObjectInput(
        map['serviceBusTopicMessage'],
        ServiceBusTopicMessage.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        JobActionType.fromValue,
      ),
    );
  }
}
