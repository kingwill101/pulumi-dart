// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_system_topic_args_doc}
/// Arguments for getSystemTopic.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_system_topic_args_doc}
class const GetSystemTopicArgs({
  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the system topic.
  required final pulumi.Input<String> systemTopicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'systemTopicName': systemTopicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      systemTopicName: pulumi.decodeInput(
        map['systemTopicName'],
        pulumi.decodeString,
      ),
    );
  }
}
