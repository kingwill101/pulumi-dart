import 'package:pulumi/pulumi.dart' as pulumi;

enum EngineType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aurora("aurora"),
  auroraMysql("aurora-mysql"),
  auroraPostgresql("aurora-postgresql"),
  mysql("mysql"),
  postgres("postgres");

  static EngineType fromValue(String value) => switch (value) {
    "aurora" => .aurora,
    "aurora-mysql" => .auroraMysql,
    "aurora-postgresql" => .auroraPostgresql,
    "mysql" => .mysql,
    "postgres" => .postgres,
    _ => throw ArgumentError('Unknown EngineType value: $value'),
  };
}
