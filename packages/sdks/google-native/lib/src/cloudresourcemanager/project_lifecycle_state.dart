import 'package:pulumi/pulumi.dart' as pulumi;

/// The Project lifecycle state. Read-only.
enum ProjectLifecycleState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lifecycleStateUnspecified("LIFECYCLE_STATE_UNSPECIFIED"),
  active("ACTIVE"),
  deleteRequested("DELETE_REQUESTED"),
  deleteInProgress("DELETE_IN_PROGRESS");

  static ProjectLifecycleState fromValue(String value) => switch (value) {
    "LIFECYCLE_STATE_UNSPECIFIED" => .lifecycleStateUnspecified,
    "ACTIVE" => .active,
    "DELETE_REQUESTED" => .deleteRequested,
    "DELETE_IN_PROGRESS" => .deleteInProgress,
    _ => throw ArgumentError('Unknown ProjectLifecycleState value: $value'),
  };
}
