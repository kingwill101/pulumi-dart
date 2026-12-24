// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContactListTopic({
  /// Default subscription status to be applied to a contact if the contact has not noted their preference for subscribing to a topic.
  required final pulumi.Input<String> defaultSubscriptionStatus,

  /// Description of what the topic is about, which the contact will see.
  final pulumi.Input<String?>? description,

  /// Name of the topic the contact will see.
  required final pulumi.Input<String> displayName,

  /// Name of the topic.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSubscriptionStatus': defaultSubscriptionStatus,
      'description': ?description,
      'displayName': displayName,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSubscriptionStatus: pulumi.decodeInput(
        map['defaultSubscriptionStatus'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
    );
  }
}
