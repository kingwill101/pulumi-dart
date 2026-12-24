import 'package:pulumi/pulumi.dart' as pulumi;

/// The current serving state of the Cloud SQL instance.
enum InstanceState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlInstanceStateUnspecified("SQL_INSTANCE_STATE_UNSPECIFIED"),
  runnable("RUNNABLE"),
  suspended("SUSPENDED"),
  pendingDelete("PENDING_DELETE"),
  pendingCreate("PENDING_CREATE"),
  maintenance("MAINTENANCE"),
  failed("FAILED"),
  onlineMaintenance("ONLINE_MAINTENANCE");

  static InstanceState fromValue(String value) => switch (value) {
    "SQL_INSTANCE_STATE_UNSPECIFIED" => .sqlInstanceStateUnspecified,
    "RUNNABLE" => .runnable,
    "SUSPENDED" => .suspended,
    "PENDING_DELETE" => .pendingDelete,
    "PENDING_CREATE" => .pendingCreate,
    "MAINTENANCE" => .maintenance,
    "FAILED" => .failed,
    "ONLINE_MAINTENANCE" => .onlineMaintenance,
    _ => throw ArgumentError('Unknown InstanceState value: $value'),
  };
}
