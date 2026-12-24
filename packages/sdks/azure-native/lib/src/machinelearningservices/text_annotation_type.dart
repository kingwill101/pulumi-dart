import 'package:pulumi/pulumi.dart' as pulumi;

/// Annotation type of text labeling job.
enum TextAnnotationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClassification("Classification"),
  valueNamedEntityRecognition("NamedEntityRecognition");

  static TextAnnotationType fromValue(String value) => switch (value) {
    "Classification" => .valueClassification,
    "NamedEntityRecognition" => .valueNamedEntityRecognition,
    _ => throw ArgumentError('Unknown TextAnnotationType value: $value'),
  };
}
