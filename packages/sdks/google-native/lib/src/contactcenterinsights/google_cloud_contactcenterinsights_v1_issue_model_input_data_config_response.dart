// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configs for the input data used to create the issue model.
class const GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigResponse({
  /// A filter to reduce the conversations used for training the model to a specific subset.
  required final pulumi.Input<String> filter,

  /// Medium of conversations used in training data. This field is being deprecated. To specify the medium to be used in training a new issue model, set the `medium` field on `filter`.
  required final pulumi.Input<String> medium,

  /// Number of conversations used in training. Output only.
  required final pulumi.Input<String> trainingConversationsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': filter,
      'medium': medium,
      'trainingConversationsCount': trainingConversationsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      medium: pulumi.decodeInput(map['medium'], pulumi.decodeString),
      trainingConversationsCount: pulumi.decodeInput(
        map['trainingConversationsCount'],
        pulumi.decodeString,
      ),
    );
  }
}
