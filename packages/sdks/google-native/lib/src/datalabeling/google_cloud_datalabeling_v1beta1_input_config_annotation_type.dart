import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of annotation to be performed on this data. You must specify this field if you are using this InputConfig in an EvaluationJob.
enum GoogleCloudDatalabelingV1beta1InputConfigAnnotationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  annotationTypeUnspecified("ANNOTATION_TYPE_UNSPECIFIED"),
  imageClassificationAnnotation("IMAGE_CLASSIFICATION_ANNOTATION"),
  imageBoundingBoxAnnotation("IMAGE_BOUNDING_BOX_ANNOTATION"),
  imageOrientedBoundingBoxAnnotation("IMAGE_ORIENTED_BOUNDING_BOX_ANNOTATION"),
  imageBoundingPolyAnnotation("IMAGE_BOUNDING_POLY_ANNOTATION"),
  imagePolylineAnnotation("IMAGE_POLYLINE_ANNOTATION"),
  imageSegmentationAnnotation("IMAGE_SEGMENTATION_ANNOTATION"),
  videoShotsClassificationAnnotation("VIDEO_SHOTS_CLASSIFICATION_ANNOTATION"),
  videoObjectTrackingAnnotation("VIDEO_OBJECT_TRACKING_ANNOTATION"),
  videoObjectDetectionAnnotation("VIDEO_OBJECT_DETECTION_ANNOTATION"),
  videoEventAnnotation("VIDEO_EVENT_ANNOTATION"),
  textClassificationAnnotation("TEXT_CLASSIFICATION_ANNOTATION"),
  textEntityExtractionAnnotation("TEXT_ENTITY_EXTRACTION_ANNOTATION"),
  generalClassificationAnnotation("GENERAL_CLASSIFICATION_ANNOTATION");

  static GoogleCloudDatalabelingV1beta1InputConfigAnnotationType fromValue(
    String value,
  ) => switch (value) {
    "ANNOTATION_TYPE_UNSPECIFIED" => .annotationTypeUnspecified,
    "IMAGE_CLASSIFICATION_ANNOTATION" => .imageClassificationAnnotation,
    "IMAGE_BOUNDING_BOX_ANNOTATION" => .imageBoundingBoxAnnotation,
    "IMAGE_ORIENTED_BOUNDING_BOX_ANNOTATION" =>
      .imageOrientedBoundingBoxAnnotation,
    "IMAGE_BOUNDING_POLY_ANNOTATION" => .imageBoundingPolyAnnotation,
    "IMAGE_POLYLINE_ANNOTATION" => .imagePolylineAnnotation,
    "IMAGE_SEGMENTATION_ANNOTATION" => .imageSegmentationAnnotation,
    "VIDEO_SHOTS_CLASSIFICATION_ANNOTATION" =>
      .videoShotsClassificationAnnotation,
    "VIDEO_OBJECT_TRACKING_ANNOTATION" => .videoObjectTrackingAnnotation,
    "VIDEO_OBJECT_DETECTION_ANNOTATION" => .videoObjectDetectionAnnotation,
    "VIDEO_EVENT_ANNOTATION" => .videoEventAnnotation,
    "TEXT_CLASSIFICATION_ANNOTATION" => .textClassificationAnnotation,
    "TEXT_ENTITY_EXTRACTION_ANNOTATION" => .textEntityExtractionAnnotation,
    "GENERAL_CLASSIFICATION_ANNOTATION" => .generalClassificationAnnotation,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatalabelingV1beta1InputConfigAnnotationType value: $value',
    ),
  };
}
