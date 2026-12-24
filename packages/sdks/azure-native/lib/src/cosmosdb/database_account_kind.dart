import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of database account. This can only be set at database account creation.
enum DatabaseAccountKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGlobalDocumentDB("GlobalDocumentDB"),
  valueMongoDB("MongoDB"),
  valueParse("Parse");

  static DatabaseAccountKind fromValue(String value) => switch (value) {
    "GlobalDocumentDB" => .valueGlobalDocumentDB,
    "MongoDB" => .valueMongoDB,
    "Parse" => .valueParse,
    _ => throw ArgumentError('Unknown DatabaseAccountKind value: $value'),
  };
}
