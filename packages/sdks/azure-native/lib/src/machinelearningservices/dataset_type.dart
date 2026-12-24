import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies dataset type.
enum DatasetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTabular("tabular"),
  valueFile("file");

  static DatasetType fromValue(String value) => switch (value) {
    "tabular" => .valueTabular,
    "file" => .valueFile,
    _ => throw ArgumentError('Unknown DatasetType value: $value'),
  };
}
