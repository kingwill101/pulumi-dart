import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of asset reference.
enum ReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  id("Id"),
  dataPath("DataPath"),
  outputPath("OutputPath");

  static ReferenceType fromValue(String value) => switch (value) {
    "Id" => .id,
    "DataPath" => .dataPath,
    "OutputPath" => .outputPath,
    _ => throw ArgumentError('Unknown ReferenceType value: $value'),
  };
}
