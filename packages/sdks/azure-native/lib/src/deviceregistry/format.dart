import 'package:pulumi/pulumi.dart' as pulumi;

/// Format of the schema.
enum Format(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jsonSchemaDraft7("JsonSchema/draft-07"),
  delta10("Delta/1.0");

  static Format fromValue(String value) => switch (value) {
    "JsonSchema/draft-07" => .jsonSchemaDraft7,
    "Delta/1.0" => .delta10,
    _ => throw ArgumentError('Unknown Format value: $value'),
  };
}
