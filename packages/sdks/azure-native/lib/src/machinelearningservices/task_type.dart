import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Task type for AutoMLJob.
enum TaskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  classification("Classification"),
  regression("Regression"),
  forecasting("Forecasting"),
  imageClassification("ImageClassification"),
  imageClassificationMultilabel("ImageClassificationMultilabel"),
  imageObjectDetection("ImageObjectDetection"),
  imageInstanceSegmentation("ImageInstanceSegmentation"),
  textClassification("TextClassification"),
  textClassificationMultilabel("TextClassificationMultilabel"),
  textNER("TextNER");

  static TaskType fromValue(String value) => switch (value) {
    "Classification" => .classification,
    "Regression" => .regression,
    "Forecasting" => .forecasting,
    "ImageClassification" => .imageClassification,
    "ImageClassificationMultilabel" => .imageClassificationMultilabel,
    "ImageObjectDetection" => .imageObjectDetection,
    "ImageInstanceSegmentation" => .imageInstanceSegmentation,
    "TextClassification" => .textClassification,
    "TextClassificationMultilabel" => .textClassificationMultilabel,
    "TextNER" => .textNER,
    _ => throw ArgumentError('Unknown TaskType value: $value'),
  };
}
