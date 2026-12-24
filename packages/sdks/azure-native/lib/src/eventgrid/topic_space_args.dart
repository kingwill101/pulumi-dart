// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_topic_space_args_doc}
/// The set of arguments for TopicSpace.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_topic_space_args_doc}
class const TopicSpaceArgs({
  /// Description for the Topic Space resource.
  final pulumi.Input<String?>? description,

  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// The topic space name.
  final pulumi.Input<String?>? topicSpaceName,

  /// The topic filters in the topic space.
  /// Example: "topicTemplates": [
  /// "devices/foo/bar",
  /// "devices/topic1/+",
  /// "devices/${principal.name}/${principal.attributes.keyName}" ].
  final pulumi.Input<List<String>?>? topicTemplates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'topicSpaceName': ?topicSpaceName,
      'topicTemplates': ?topicTemplates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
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
      topicSpaceName: pulumi.decodeOptionalInput(
        map['topicSpaceName'],
        pulumi.decodeString,
      ),
      topicTemplates: pulumi.decodeOptionalInput(
        map['topicTemplates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
