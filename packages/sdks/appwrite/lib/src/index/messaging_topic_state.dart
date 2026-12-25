import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MessagingTopic resources.
class const MessagingTopicState({
  /// The topic creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The topic ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? messagingTopicId,

  /// The topic name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Subscribe permissions.
  final pulumi.Input<List<String>?>? subscribes,

  /// The topic last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'messagingTopicId': ?messagingTopicId,
      'name': ?name,
      'projectId': ?projectId,
      'subscribes': ?subscribes,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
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
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
