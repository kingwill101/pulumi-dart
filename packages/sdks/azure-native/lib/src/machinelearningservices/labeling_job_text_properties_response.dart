// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a labeling job for text data
class LabelingJobTextPropertiesResponse {
  /// Annotation type of text labeling job.
  final pulumi.Input<String?>? annotationType;

  /// Media type of data asset.
  /// Expected value is 'Text'.
  final pulumi.Input<String> mediaType;

  /// Creates a new [LabelingJobTextPropertiesResponse].
  /// [annotationType] Annotation type of text labeling job.
  /// [mediaType] Media type of data asset.
  new({pulumi.Input<String?>? annotationType, required this.mediaType})
    : annotationType =
          annotationType ?? pulumi.Input.fromValue('Classification');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationType': ?annotationType,
      'mediaType': mediaType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationType: pulumi.decodeOptionalInput(
        map['annotationType'],
        pulumi.decodeString,
      ),
      mediaType: pulumi.decodeInput(map['mediaType'], pulumi.decodeString),
    );
  }
}
