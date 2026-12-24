// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a labeling job for image data
class LabelingJobImageProperties {
  /// Annotation type of image labeling job.
  final pulumi.Input<dynamic>? annotationType;

  /// Media type of data asset.
  /// Expected value is 'Image'.
  final pulumi.Input<String> mediaType;

  /// Creates a new [LabelingJobImageProperties].
  /// [annotationType] Annotation type of image labeling job.
  /// [mediaType] Media type of data asset.
  new({pulumi.Input<dynamic>? annotationType, required this.mediaType})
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
        (value) => value,
      ),
      mediaType: pulumi.decodeInput(map['mediaType'], pulumi.decodeString),
    );
  }
}
