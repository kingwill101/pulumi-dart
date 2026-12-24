// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalabeling_v1beta1_get_feedback_message_args_doc}
/// Arguments for getFeedbackMessage.
/// {@endtemplate}
/// {@macro pulumi_datalabeling_v1beta1_get_feedback_message_args_doc}
class const GetFeedbackMessageArgs({
  required final pulumi.Input<String> annotatedDatasetId,
  required final pulumi.Input<String> datasetId,
  required final pulumi.Input<String> feedbackMessageId,
  required final pulumi.Input<String> feedbackThreadId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotatedDatasetId': annotatedDatasetId,
      'datasetId': datasetId,
      'feedbackMessageId': feedbackMessageId,
      'feedbackThreadId': feedbackThreadId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotatedDatasetId: pulumi.decodeInput(
        map['annotatedDatasetId'],
        pulumi.decodeString,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      feedbackMessageId: pulumi.decodeInput(
        map['feedbackMessageId'],
        pulumi.decodeString,
      ),
      feedbackThreadId: pulumi.decodeInput(
        map['feedbackThreadId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
