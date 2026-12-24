import 'package:pulumi/pulumi.dart' as pulumi;

/// The state.
enum SubscriptionTransitioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  registered("Registered"),
  unregistered("Unregistered"),
  warned("Warned"),
  suspended("Suspended"),
  deleted("Deleted"),
  warnedToRegistered("WarnedToRegistered"),
  warnedToSuspended("WarnedToSuspended"),
  warnedToDeleted("WarnedToDeleted"),
  warnedToUnregistered("WarnedToUnregistered"),
  suspendedToRegistered("SuspendedToRegistered"),
  suspendedToWarned("SuspendedToWarned"),
  suspendedToDeleted("SuspendedToDeleted"),
  suspendedToUnregistered("SuspendedToUnregistered");

  static SubscriptionTransitioningState fromValue(String value) =>
      switch (value) {
        "Registered" => .registered,
        "Unregistered" => .unregistered,
        "Warned" => .warned,
        "Suspended" => .suspended,
        "Deleted" => .deleted,
        "WarnedToRegistered" => .warnedToRegistered,
        "WarnedToSuspended" => .warnedToSuspended,
        "WarnedToDeleted" => .warnedToDeleted,
        "WarnedToUnregistered" => .warnedToUnregistered,
        "SuspendedToRegistered" => .suspendedToRegistered,
        "SuspendedToWarned" => .suspendedToWarned,
        "SuspendedToDeleted" => .suspendedToDeleted,
        "SuspendedToUnregistered" => .suspendedToUnregistered,
        _ => throw ArgumentError(
          'Unknown SubscriptionTransitioningState value: $value',
        ),
      };
}
