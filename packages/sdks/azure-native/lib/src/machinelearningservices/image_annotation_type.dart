import 'package:pulumi/pulumi.dart' as pulumi;

/// Annotation type of image labeling job.
enum ImageAnnotationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClassification("Classification"),
  valueBoundingBox("BoundingBox"),
  valueInstanceSegmentation("InstanceSegmentation");

  static ImageAnnotationType fromValue(String value) => switch (value) {
    "Classification" => .valueClassification,
    "BoundingBox" => .valueBoundingBox,
    "InstanceSegmentation" => .valueInstanceSegmentation,
    _ => throw ArgumentError('Unknown ImageAnnotationType value: $value'),
  };
}
