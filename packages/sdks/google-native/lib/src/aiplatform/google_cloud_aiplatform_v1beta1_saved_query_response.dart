// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A SavedQuery is a view of the dataset. It references a subset of annotations by problem type and filters.
class const GoogleCloudAiplatformV1beta1SavedQueryResponse({
  /// Filters on the Annotations in the dataset.
  required final pulumi.Input<String> annotationFilter,

  /// Number of AnnotationSpecs in the context of the SavedQuery.
  required final pulumi.Input<int> annotationSpecCount,

  /// Timestamp when this SavedQuery was created.
  required final pulumi.Input<String> createTime,

  /// The user-defined name of the SavedQuery. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  required final pulumi.Input<String> displayName,

  /// Used to perform a consistent read-modify-write update. If not set, a blind "overwrite" update happens.
  required final pulumi.Input<String> etag,

  /// Some additional information about the SavedQuery.
  required final pulumi.Input<dynamic> metadata,

  /// Resource name of the SavedQuery.
  required final pulumi.Input<String> name,

  /// Problem type of the SavedQuery. Allowed values: * IMAGE_CLASSIFICATION_SINGLE_LABEL * IMAGE_CLASSIFICATION_MULTI_LABEL * IMAGE_BOUNDING_POLY * IMAGE_BOUNDING_BOX * TEXT_CLASSIFICATION_SINGLE_LABEL * TEXT_CLASSIFICATION_MULTI_LABEL * TEXT_EXTRACTION * TEXT_SENTIMENT * VIDEO_CLASSIFICATION * VIDEO_OBJECT_TRACKING
  required final pulumi.Input<String> problemType,

  /// If the Annotations belonging to the SavedQuery can be used for AutoML training.
  required final pulumi.Input<bool> supportAutomlTraining,

  /// Timestamp when SavedQuery was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationFilter': annotationFilter,
      'annotationSpecCount': annotationSpecCount,
      'createTime': createTime,
      'displayName': displayName,
      'etag': etag,
      'metadata': metadata,
      'name': name,
      'problemType': problemType,
      'supportAutomlTraining': supportAutomlTraining,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationFilter: pulumi.decodeInput(
        map['annotationFilter'],
        pulumi.decodeString,
      ),
      annotationSpecCount: pulumi.decodeInput(
        map['annotationSpecCount'],
        pulumi.decodeInt,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      metadata: pulumi.decodeInput(map['metadata'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      problemType: pulumi.decodeInput(map['problemType'], pulumi.decodeString),
      supportAutomlTraining: pulumi.decodeInput(
        map['supportAutomlTraining'],
        pulumi.decodeBool,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
