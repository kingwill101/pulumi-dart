// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_bridge_configuration_response.dart';
import 'lambda_configuration_response.dart';
import 'queue_configuration_response.dart';
import 'topic_configuration_response.dart';

/// Definition of NotificationConfiguration
class const NotificationConfigurationResponse({
  /// Enables delivery of events to Amazon EventBridge. Amazon S3 can send events to Amazon EventBridge whenever certain events happen in your bucket, see [Using EventBridge](https://docs.aws.amazon.com/AmazonS3/latest/userguide/EventBridge.html) in the *Amazon S3 User Guide*. Unlike other destinations, delivery of events to EventBridge can be either enabled or disabled for a bucket. If enabled, all events will be sent to EventBridge and you can use EventBridge rules to route events to additional targets. For more information, see [What Is Amazon EventBridge](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-what-is.html) in the *Amazon EventBridge User Guide*
  final pulumi.Input<EventBridgeConfigurationResponse?>?
  eventBridgeConfiguration,

  /// Describes the LAMlong functions to invoke and the events for which to invoke them.
  final pulumi.Input<List<LambdaConfigurationResponse>?>? lambdaConfigurations,

  /// The Amazon Simple Queue Service queues to publish messages to and the events for which to publish messages.
  final pulumi.Input<List<QueueConfigurationResponse>?>? queueConfigurations,

  /// The topic to which notifications are sent and the events for which notifications are generated.
  final pulumi.Input<List<TopicConfigurationResponse>?>? topicConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventBridgeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EventBridgeConfigurationResponse,
            Map<String, dynamic>
          >(eventBridgeConfiguration, (value) => value.toMap()),
      'lambdaConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LambdaConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            lambdaConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  LambdaConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queueConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueueConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            queueConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  QueueConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'topicConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            topicConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  TopicConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventBridgeConfiguration: pulumi.decodeOptionalObjectInput(
        map['eventBridgeConfiguration'],
        EventBridgeConfigurationResponse.fromMap,
      ),
      lambdaConfigurations: pulumi.decodeOptionalInput(
        map['lambdaConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, LambdaConfigurationResponse.fromMap),
      ),
      queueConfigurations: pulumi.decodeOptionalInput(
        map['queueConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, QueueConfigurationResponse.fromMap),
      ),
      topicConfigurations: pulumi.decodeOptionalInput(
        map['topicConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, TopicConfigurationResponse.fromMap),
      ),
    );
  }
}
