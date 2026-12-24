// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFeedbackMessage.
class const GetFeedbackMessageResult({
  /// String content of the feedback. Maximum of 10000 characters.
  final String? body,

  /// Create time.
  final String? createTime,

  /// The image storing this feedback if the feedback is an image representing operator's comments.
  final String? image,

  /// Name of the feedback message in a feedback thread. Format: 'project/{project_id}/datasets/{dataset_id}/annotatedDatasets/{annotated_dataset_id}/feedbackThreads/{feedback_thread_id}/feedbackMessage/{feedback_message_id}'
  final String? name,
  final Map<String, dynamic>? operatorFeedbackMetadata,
  final Map<String, dynamic>? requesterFeedbackMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'createTime': ?createTime,
      'image': ?image,
      'name': ?name,
      'operatorFeedbackMetadata': ?operatorFeedbackMetadata,
      'requesterFeedbackMetadata': ?requesterFeedbackMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptional(map['body'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      image: pulumi.decodeOptional(map['image'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operatorFeedbackMetadata: pulumi.decodeOptional(
        map['operatorFeedbackMetadata'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      requesterFeedbackMetadata: pulumi.decodeOptional(
        map['requesterFeedbackMetadata'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
