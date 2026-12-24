// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_get_consumer_group_args_doc}
/// Arguments for getConsumerGroup.
/// {@endtemplate}
/// {@macro pulumi_eventhub_get_consumer_group_args_doc}
class const GetConsumerGroupArgs({
  /// The consumer group name
  required final pulumi.Input<String> consumerGroupName,

  /// The Event Hub name
  required final pulumi.Input<String> eventHubName,

  /// The Namespace name
  required final pulumi.Input<String> namespaceName,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroupName': consumerGroupName,
      'eventHubName': eventHubName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroupName: pulumi.decodeInput(
        map['consumerGroupName'],
        pulumi.decodeString,
      ),
      eventHubName: pulumi.decodeInput(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
