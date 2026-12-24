import 'package:pulumi/pulumi.dart' as pulumi;

/// The target type.
enum JobTargetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTargetGroup("TargetGroup"),
  valueSqlDatabase("SqlDatabase"),
  valueSqlElasticPool("SqlElasticPool"),
  valueSqlShardMap("SqlShardMap"),
  valueSqlServer("SqlServer");

  static JobTargetType fromValue(String value) => switch (value) {
    "TargetGroup" => .valueTargetGroup,
    "SqlDatabase" => .valueSqlDatabase,
    "SqlElasticPool" => .valueSqlElasticPool,
    "SqlShardMap" => .valueSqlShardMap,
    "SqlServer" => .valueSqlServer,
    _ => throw ArgumentError('Unknown JobTargetType value: $value'),
  };
}
