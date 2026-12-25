import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_messaging_topic_messaging_topic_args_doc}
/// The set of arguments for MessagingTopic.
/// {@endtemplate}
/// {@macro pulumi_index_messaging_topic_messaging_topic_args_doc}
class const MessagingTopicArgs({
  /// The topic ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? messagingTopicId,

  /// The topic name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Subscribe permissions.
  final pulumi.Input<List<String>?>? subscribes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messagingTopicId': ?messagingTopicId,
      'name': ?name,
      'projectId': ?projectId,
      'subscribes': ?subscribes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messagingTopicId: pulumi.decodeOptionalInput(
        map['messagingTopicId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      subscribes: pulumi.decodeOptionalInput(
        map['subscribes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
