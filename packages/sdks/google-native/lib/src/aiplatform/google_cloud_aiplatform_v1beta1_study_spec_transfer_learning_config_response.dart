// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This contains flag for manually disabling transfer learning for a study. The names of prior studies being used for transfer learning (if any) are also listed here.
class const GoogleCloudAiplatformV1beta1StudySpecTransferLearningConfigResponse({
  /// Flag to to manually prevent vizier from using transfer learning on a new study. Otherwise, vizier will automatically determine whether or not to use transfer learning.
  required final pulumi.Input<bool> disableTransferLearning,

  /// Names of previously completed studies
  required final pulumi.Input<List<String>> priorStudyNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableTransferLearning': disableTransferLearning,
      'priorStudyNames': priorStudyNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableTransferLearning: pulumi.decodeInput(
        map['disableTransferLearning'],
        pulumi.decodeBool,
      ),
      priorStudyNames: pulumi.decodeInput(
        map['priorStudyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
