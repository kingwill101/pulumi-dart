// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalabeling_v1beta1_feedback_message_args_doc}
/// The set of arguments for FeedbackMessage.
/// {@endtemplate}
/// {@macro pulumi_datalabeling_v1beta1_feedback_message_args_doc}
class const FeedbackMessageArgs({
  required final pulumi.Input<String> annotatedDatasetId,

  /// String content of the feedback. Maximum of 10000 characters.
  final pulumi.Input<String?>? body,

  /// Create time.
  final pulumi.Input<String?>? createTime,
  required final pulumi.Input<String> datasetId,
  required final pulumi.Input<String> feedbackThreadId,

  /// The image storing this feedback if the feedback is an image representing operator's comments.
  final pulumi.Input<String?>? image,

  /// Name of the feedback message in a feedback thread. Format: 'project/{project_id}/datasets/{dataset_id}/annotatedDatasets/{annotated_dataset_id}/feedbackThreads/{feedback_thread_id}/feedbackMessage/{feedback_message_id}'
  final pulumi.Input<String?>? name,
  final pulumi.Input<Map<String, dynamic>?>? operatorFeedbackMetadata,
  final pulumi.Input<String?>? project,
  final pulumi.Input<Map<String, dynamic>?>? requesterFeedbackMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotatedDatasetId': annotatedDatasetId,
      'body': ?body,
      'createTime': ?createTime,
      'datasetId': datasetId,
      'feedbackThreadId': feedbackThreadId,
      'image': ?image,
      'name': ?name,
      'operatorFeedbackMetadata': ?operatorFeedbackMetadata,
      'project': ?project,
      'requesterFeedbackMetadata': ?requesterFeedbackMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotatedDatasetId: pulumi.decodeInput(
        map['annotatedDatasetId'],
        pulumi.decodeString,
      ),
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      feedbackThreadId: pulumi.decodeInput(
        map['feedbackThreadId'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operatorFeedbackMetadata: pulumi.decodeOptionalInput(
        map['operatorFeedbackMetadata'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requesterFeedbackMetadata: pulumi.decodeOptionalInput(
        map['requesterFeedbackMetadata'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
