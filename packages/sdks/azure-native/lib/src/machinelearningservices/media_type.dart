import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Media type of the job.
enum MediaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueImage("Image"),
  valueText("Text");

  static MediaType fromValue(String value) => switch (value) {
    "Image" => .valueImage,
    "Text" => .valueText,
    _ => throw ArgumentError('Unknown MediaType value: $value'),
  };
}
