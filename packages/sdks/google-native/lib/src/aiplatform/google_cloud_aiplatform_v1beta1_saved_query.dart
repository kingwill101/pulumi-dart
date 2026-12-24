// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A SavedQuery is a view of the dataset. It references a subset of annotations by problem type and filters.
class const GoogleCloudAiplatformV1beta1SavedQuery({
  /// The user-defined name of the SavedQuery. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  required final pulumi.Input<String> displayName,

  /// Used to perform a consistent read-modify-write update. If not set, a blind "overwrite" update happens.
  final pulumi.Input<String?>? etag,

  /// Some additional information about the SavedQuery.
  final pulumi.Input<dynamic>? metadata,

  /// Problem type of the SavedQuery. Allowed values: * IMAGE_CLASSIFICATION_SINGLE_LABEL * IMAGE_CLASSIFICATION_MULTI_LABEL * IMAGE_BOUNDING_POLY * IMAGE_BOUNDING_BOX * TEXT_CLASSIFICATION_SINGLE_LABEL * TEXT_CLASSIFICATION_MULTI_LABEL * TEXT_EXTRACTION * TEXT_SENTIMENT * VIDEO_CLASSIFICATION * VIDEO_OBJECT_TRACKING
  required final pulumi.Input<String> problemType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'etag': ?etag,
      'metadata': ?metadata,
      'problemType': problemType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      problemType: pulumi.decodeInput(map['problemType'], pulumi.decodeString),
    );
  }
}
