// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_namespace_topic_args_doc}
/// The set of arguments for NamespaceTopic.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_namespace_topic_args_doc}
class NamespaceTopicArgs {
  /// Event retention for the namespace topic expressed in days. The property default value is 1 day.
  /// Min event retention duration value is 1 day and max event retention duration value is 1 day.
  final pulumi.Input<int?>? eventRetentionInDays;

  /// This determines the format that is expected for incoming events published to the topic.
  final pulumi.Input<dynamic>? inputSchema;

  /// Name of the namespace.
  final pulumi.Input<String> namespaceName;

  /// Publisher type of the namespace topic.
  final pulumi.Input<dynamic>? publisherType;

  /// The name of the resource group within the user's subscription.
  final pulumi.Input<String> resourceGroupName;

  /// Name of the namespace topic.
  final pulumi.Input<String?>? topicName;

  /// Creates a new [NamespaceTopicArgs].
  /// [eventRetentionInDays] Event retention for the namespace topic expressed in days. The property default value is 1 day.
  /// [inputSchema] This determines the format that is expected for incoming events published to the topic.
  /// [namespaceName] Name of the namespace.
  /// [publisherType] Publisher type of the namespace topic.
  /// [resourceGroupName] The name of the resource group within the user's subscription.
  /// [topicName] Name of the namespace topic.
  new({
    this.eventRetentionInDays,
    pulumi.Input<dynamic>? inputSchema,
    required this.namespaceName,
    this.publisherType,
    required this.resourceGroupName,
    this.topicName,
  }) : inputSchema =
           inputSchema ?? pulumi.Input.fromValue('CloudEventSchemaV1_0');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventRetentionInDays': ?eventRetentionInDays,
      'inputSchema': ?inputSchema,
      'namespaceName': namespaceName,
      'publisherType': ?publisherType,
      'resourceGroupName': resourceGroupName,
      'topicName': ?topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventRetentionInDays: pulumi.decodeOptionalInput(
        map['eventRetentionInDays'],
        pulumi.decodeInt,
      ),
      inputSchema: pulumi.decodeOptionalInput(
        map['inputSchema'],
        (value) => value,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      publisherType: pulumi.decodeOptionalInput(
        map['publisherType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicName: pulumi.decodeOptionalInput(
        map['topicName'],
        pulumi.decodeString,
      ),
    );
  }
}
