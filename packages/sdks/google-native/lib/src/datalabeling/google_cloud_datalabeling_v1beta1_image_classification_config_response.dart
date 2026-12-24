// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Config for image classification human labeling task.
class const GoogleCloudDatalabelingV1beta1ImageClassificationConfigResponse({
  /// Optional. If allow_multi_label is true, contributors are able to choose multiple labels for one image.
  required final pulumi.Input<bool> allowMultiLabel,

  /// Annotation spec set resource name.
  required final pulumi.Input<String> annotationSpecSet,

  /// Optional. The type of how to aggregate answers.
  required final pulumi.Input<String> answerAggregationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowMultiLabel': allowMultiLabel,
      'annotationSpecSet': annotationSpecSet,
      'answerAggregationType': answerAggregationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowMultiLabel: pulumi.decodeInput(
        map['allowMultiLabel'],
        pulumi.decodeBool,
      ),
      annotationSpecSet: pulumi.decodeInput(
        map['annotationSpecSet'],
        pulumi.decodeString,
      ),
      answerAggregationType: pulumi.decodeInput(
        map['answerAggregationType'],
        pulumi.decodeString,
      ),
    );
  }
}
