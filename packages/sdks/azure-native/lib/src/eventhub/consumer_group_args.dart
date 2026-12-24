// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_consumer_group_args_doc}
/// The set of arguments for ConsumerGroup.
/// {@endtemplate}
/// {@macro pulumi_eventhub_consumer_group_args_doc}
class const ConsumerGroupArgs({
  /// The consumer group name
  final pulumi.Input<String?>? consumerGroupName,

  /// The Event Hub name
  required final pulumi.Input<String> eventHubName,

  /// The Namespace name
  required final pulumi.Input<String> namespaceName,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// User Metadata is a placeholder to store user-defined string data with maximum length 1024. e.g. it can be used to store descriptive data, such as list of teams and their contact information also user-defined configuration settings can be stored.
  final pulumi.Input<String?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroupName': ?consumerGroupName,
      'eventHubName': eventHubName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroupName: pulumi.decodeOptionalInput(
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
      userMetadata: pulumi.decodeOptionalInput(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
