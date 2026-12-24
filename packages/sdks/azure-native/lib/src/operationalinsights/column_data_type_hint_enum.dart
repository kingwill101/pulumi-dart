import 'package:pulumi/pulumi.dart' as pulumi;

/// Column data type logical hint.
enum ColumnDataTypeHintEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  uri("uri"),
  guid("guid"),
  armPath("armPath"),
  ip("ip"),
  vector16("vector16");

  static ColumnDataTypeHintEnum fromValue(String value) => switch (value) {
    "uri" => .uri,
    "guid" => .guid,
    "armPath" => .armPath,
    "ip" => .ip,
    "vector16" => .vector16,
    _ => throw ArgumentError('Unknown ColumnDataTypeHintEnum value: $value'),
  };
}
