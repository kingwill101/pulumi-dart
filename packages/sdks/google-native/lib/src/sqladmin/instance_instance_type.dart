import 'package:pulumi/pulumi.dart' as pulumi;

/// The instance type.
enum InstanceInstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlInstanceTypeUnspecified("SQL_INSTANCE_TYPE_UNSPECIFIED"),
  cloudSqlInstance("CLOUD_SQL_INSTANCE"),
  onPremisesInstance("ON_PREMISES_INSTANCE"),
  readReplicaInstance("READ_REPLICA_INSTANCE");

  static InstanceInstanceType fromValue(String value) => switch (value) {
    "SQL_INSTANCE_TYPE_UNSPECIFIED" => .sqlInstanceTypeUnspecified,
    "CLOUD_SQL_INSTANCE" => .cloudSqlInstance,
    "ON_PREMISES_INSTANCE" => .onPremisesInstance,
    "READ_REPLICA_INSTANCE" => .readReplicaInstance,
    _ => throw ArgumentError('Unknown InstanceInstanceType value: $value'),
  };
}
