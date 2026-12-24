// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_topic_space_args_doc}
/// Arguments for getTopicSpace.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_topic_space_args_doc}
class const GetTopicSpaceArgs({
  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Topic space.
  required final pulumi.Input<String> topicSpaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'topicSpaceName': topicSpaceName,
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
      topicSpaceName: pulumi.decodeInput(
        map['topicSpaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
