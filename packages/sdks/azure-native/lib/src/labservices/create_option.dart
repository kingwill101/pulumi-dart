import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates what lab virtual machines are created from.
enum CreateOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueImage("Image"),
  valueTemplateVM("TemplateVM");

  static CreateOption fromValue(String value) => switch (value) {
    "Image" => .valueImage,
    "TemplateVM" => .valueTemplateVM,
    _ => throw ArgumentError('Unknown CreateOption value: $value'),
  };
}
