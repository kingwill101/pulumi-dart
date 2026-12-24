import 'package:pulumi/pulumi.dart' as pulumi;

/// The Project lifecycle state. Read-only.
enum ProjectLifecycleStateCloudresourcemanagerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  lifecycleStateUnspecified("LIFECYCLE_STATE_UNSPECIFIED"),
  active("ACTIVE"),
  deleteRequested("DELETE_REQUESTED"),
  deleteInProgress("DELETE_IN_PROGRESS");

  static ProjectLifecycleStateCloudresourcemanagerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "LIFECYCLE_STATE_UNSPECIFIED" => .lifecycleStateUnspecified,
    "ACTIVE" => .active,
    "DELETE_REQUESTED" => .deleteRequested,
    "DELETE_IN_PROGRESS" => .deleteInProgress,
    _ => throw ArgumentError(
      'Unknown ProjectLifecycleStateCloudresourcemanagerV1beta1 value: $value',
    ),
  };
}
