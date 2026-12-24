import 'package:pulumi/pulumi.dart' as pulumi;

/// The content type of this file.
enum FileImportContentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasicIndicator("BasicIndicator"),
  valueStixIndicator("StixIndicator"),
  valueUnspecified("Unspecified");

  static FileImportContentType fromValue(String value) => switch (value) {
    "BasicIndicator" => .valueBasicIndicator,
    "StixIndicator" => .valueStixIndicator,
    "Unspecified" => .valueUnspecified,
    _ => throw ArgumentError('Unknown FileImportContentType value: $value'),
  };
}
