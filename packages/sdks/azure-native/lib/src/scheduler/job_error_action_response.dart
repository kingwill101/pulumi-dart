// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_request_response.dart';
import 'retry_policy_response.dart';
import 'service_bus_queue_message_response.dart';
import 'service_bus_topic_message_response.dart';
import 'storage_queue_message_response.dart';

class const JobErrorActionResponse({
  /// Gets or sets the storage queue message.
  final pulumi.Input<StorageQueueMessageResponse?>? queueMessage,

  /// Gets or sets the http requests.
  final pulumi.Input<HttpRequestResponse?>? request,

  /// Gets or sets the retry policy.
  final pulumi.Input<RetryPolicyResponse?>? retryPolicy,

  /// Gets or sets the service bus queue message.
  final pulumi.Input<ServiceBusQueueMessageResponse?>? serviceBusQueueMessage,

  /// Gets or sets the service bus topic message.
  final pulumi.Input<ServiceBusTopicMessageResponse?>? serviceBusTopicMessage,

  /// Gets or sets the job error action type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queueMessage':
          ?pulumi.Input.mapOptionalInputValue<
            StorageQueueMessageResponse,
            Map<String, dynamic>
          >(queueMessage, (value) => value.toMap()),
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRequestResponse,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicyResponse,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'serviceBusQueueMessage':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusQueueMessageResponse,
            Map<String, dynamic>
          >(serviceBusQueueMessage, (value) => value.toMap()),
      'serviceBusTopicMessage':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusTopicMessageResponse,
            Map<String, dynamic>
          >(serviceBusTopicMessage, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queueMessage: pulumi.decodeOptionalObjectInput(
        map['queueMessage'],
        StorageQueueMessageResponse.fromMap,
      ),
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        HttpRequestResponse.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicyResponse.fromMap,
      ),
      serviceBusQueueMessage: pulumi.decodeOptionalObjectInput(
        map['serviceBusQueueMessage'],
        ServiceBusQueueMessageResponse.fromMap,
      ),
      serviceBusTopicMessage: pulumi.decodeOptionalObjectInput(
        map['serviceBusTopicMessage'],
        ServiceBusTopicMessageResponse.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
