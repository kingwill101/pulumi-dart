import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_messaging_subscriber_messaging_subscriber_args_doc}
/// The set of arguments for MessagingSubscriber.
/// {@endtemplate}
/// {@macro pulumi_index_messaging_subscriber_messaging_subscriber_args_doc}
class const MessagingSubscriberArgs({
  /// The subscriber ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? messagingSubscriberId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The ID of the target to subscribe: an appwrite_auth_user_target, or a target Appwrite created for a user's email address or phone number. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetId,

  /// The topic ID to subscribe to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> topicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messagingSubscriberId': ?messagingSubscriberId,
      'projectId': ?projectId,
      'targetId': targetId,
      'topicId': topicId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messagingSubscriberId: pulumi.decodeOptionalInput(
        map['messagingSubscriberId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
      topicId: pulumi.decodeInput(map['topicId'], pulumi.decodeString),
    );
  }
}
