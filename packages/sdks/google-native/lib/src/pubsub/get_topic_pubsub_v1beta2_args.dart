// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pubsub_v1beta2_get_topic_pubsub_v1beta2_args_doc}
/// Arguments for getTopic.
/// {@endtemplate}
/// {@macro pulumi_pubsub_v1beta2_get_topic_pubsub_v1beta2_args_doc}
class const GetTopicPubsubV1beta2Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> topicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'topicId': topicId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      topicId: pulumi.decodeInput(map['topicId'], pulumi.decodeString),
    );
  }
}
