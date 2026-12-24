import 'package:pulumi/pulumi.dart' as pulumi;

/// The current migration job state.
enum MigrationJobStateDatamigrationV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  maintenance("MAINTENANCE"),
  draft("DRAFT"),
  creating("CREATING"),
  notStarted("NOT_STARTED"),
  running("RUNNING"),
  failed("FAILED"),
  completed("COMPLETED"),
  deleting("DELETING"),
  stopping("STOPPING"),
  stopped("STOPPED"),
  deleted("DELETED"),
  updating("UPDATING"),
  starting("STARTING"),
  restarting("RESTARTING"),
  resuming("RESUMING");

  static MigrationJobStateDatamigrationV1beta1 fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "MAINTENANCE" => .maintenance,
        "DRAFT" => .draft,
        "CREATING" => .creating,
        "NOT_STARTED" => .notStarted,
        "RUNNING" => .running,
        "FAILED" => .failed,
        "COMPLETED" => .completed,
        "DELETING" => .deleting,
        "STOPPING" => .stopping,
        "STOPPED" => .stopped,
        "DELETED" => .deleted,
        "UPDATING" => .updating,
        "STARTING" => .starting,
        "RESTARTING" => .restarting,
        "RESUMING" => .resuming,
        _ => throw ArgumentError(
          'Unknown MigrationJobStateDatamigrationV1beta1 value: $value',
        ),
      };
}
