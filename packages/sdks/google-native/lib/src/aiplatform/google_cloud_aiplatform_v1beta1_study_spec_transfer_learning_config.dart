// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This contains flag for manually disabling transfer learning for a study. The names of prior studies being used for transfer learning (if any) are also listed here.
class const GoogleCloudAiplatformV1beta1StudySpecTransferLearningConfig({
  /// Flag to to manually prevent vizier from using transfer learning on a new study. Otherwise, vizier will automatically determine whether or not to use transfer learning.
  final pulumi.Input<bool?>? disableTransferLearning,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableTransferLearning': ?disableTransferLearning,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableTransferLearning: pulumi.decodeOptionalInput(
        map['disableTransferLearning'],
        pulumi.decodeBool,
      ),
    );
  }
}
