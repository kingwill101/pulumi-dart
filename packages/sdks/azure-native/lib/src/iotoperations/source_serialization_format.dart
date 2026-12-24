import 'package:pulumi/pulumi.dart' as pulumi;

/// Content is a JSON Schema. Allowed: JSON Schema/draft-7.
enum SourceSerializationFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  json("Json");

  static SourceSerializationFormat fromValue(String value) => switch (value) {
    "Json" => .json,
    _ => throw ArgumentError('Unknown SourceSerializationFormat value: $value'),
  };
}
