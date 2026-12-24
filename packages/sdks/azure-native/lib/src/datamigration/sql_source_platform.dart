import 'package:pulumi/pulumi.dart' as pulumi;

/// Server platform type for connection
enum SqlSourcePlatform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSqlOnPrem("SqlOnPrem");

  static SqlSourcePlatform fromValue(String value) => switch (value) {
    "SqlOnPrem" => .valueSqlOnPrem,
    _ => throw ArgumentError('Unknown SqlSourcePlatform value: $value'),
  };
}
