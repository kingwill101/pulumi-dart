import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The database instance type. On creation only USER_DATABASE is allowed, which is also the default when omitted.
enum InstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseInstanceTypeUnspecified("DATABASE_INSTANCE_TYPE_UNSPECIFIED"),
  defaultDatabase("DEFAULT_DATABASE"),
  userDatabase("USER_DATABASE");

  static InstanceType fromValue(String value) => switch (value) {
    "DATABASE_INSTANCE_TYPE_UNSPECIFIED" => .databaseInstanceTypeUnspecified,
    "DEFAULT_DATABASE" => .defaultDatabase,
    "USER_DATABASE" => .userDatabase,
    _ => throw ArgumentError('Unknown InstanceType value: $value'),
  };
}
