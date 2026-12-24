// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_event_hub_consumer_group_event_hub_consumer_group_args_doc}
/// The set of arguments for EventHubConsumerGroup.
/// {@endtemplate}
/// {@macro pulumi_eventhub_event_hub_consumer_group_event_hub_consumer_group_args_doc}
class const EventHubConsumerGroupArgs({
  /// Specifies the name of the EventHub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubName,

  /// Specifies the name of the EventHub Consumer Group resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the grandparent EventHub Namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group in which the EventHub Consumer Group's grandparent Namespace exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the user metadata.
  final pulumi.Input<String?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubName': eventhubName,
      'name': ?name,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventhubName: pulumi.decodeInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userMetadata: pulumi.decodeOptionalInput(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
