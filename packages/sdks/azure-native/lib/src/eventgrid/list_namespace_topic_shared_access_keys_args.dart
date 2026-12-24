// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_list_namespace_topic_shared_access_keys_args_doc}
/// Arguments for listNamespaceTopicSharedAccessKeys.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_list_namespace_topic_shared_access_keys_args_doc}
class const ListNamespaceTopicSharedAccessKeysArgs({
  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the topic.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
    );
  }
}
