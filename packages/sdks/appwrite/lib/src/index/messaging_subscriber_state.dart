import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MessagingSubscriber resources.
class const MessagingSubscriberState({
  /// The subscriber creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The subscriber ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? messagingSubscriberId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The ID of the target to subscribe: an appwrite_auth_user_target, or a target Appwrite created for a user's email address or phone number. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetId,

  /// The topic ID to subscribe to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? topicId,

  /// The subscriber last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'messagingSubscriberId': ?messagingSubscriberId,
      'projectId': ?projectId,
      'targetId': ?targetId,
      'topicId': ?topicId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      messagingSubscriberId: pulumi.decodeOptionalInput(
        map['messagingSubscriberId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
      topicId: pulumi.decodeOptionalInput(map['topicId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
