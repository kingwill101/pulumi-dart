import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The encoding of messages validated against `schema`.
enum SchemaSettingsEncoding(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  encodingUnspecified("ENCODING_UNSPECIFIED"),
  json("JSON"),
  binary("BINARY");

  static SchemaSettingsEncoding fromValue(String value) => switch (value) {
    "ENCODING_UNSPECIFIED" => .encodingUnspecified,
    "JSON" => .json,
    "BINARY" => .binary,
    _ => throw ArgumentError('Unknown SchemaSettingsEncoding value: $value'),
  };
}
