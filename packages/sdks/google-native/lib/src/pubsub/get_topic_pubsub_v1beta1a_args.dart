// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pubsub_v1beta1a_get_topic_pubsub_v1beta1a_args_doc}
/// Arguments for getTopic.
/// {@endtemplate}
/// {@macro pulumi_pubsub_v1beta1a_get_topic_pubsub_v1beta1a_args_doc}
class const GetTopicPubsubV1beta1aArgs({
  required final pulumi.Input<String> topicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topicId': topicId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topicId: pulumi.decodeInput(map['topicId'], pulumi.decodeString),
    );
  }
}
