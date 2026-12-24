import 'package:pulumi/pulumi.dart' as pulumi;

/// Current state of the provisioning service.
enum State(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActivating("Activating"),
  valueActive("Active"),
  valueDeleting("Deleting"),
  valueDeleted("Deleted"),
  valueActivationFailed("ActivationFailed"),
  valueDeletionFailed("DeletionFailed"),
  valueTransitioning("Transitioning"),
  valueSuspending("Suspending"),
  valueSuspended("Suspended"),
  valueResuming("Resuming"),
  valueFailingOver("FailingOver"),
  valueFailoverFailed("FailoverFailed");

  static State fromValue(String value) => switch (value) {
    "Activating" => .valueActivating,
    "Active" => .valueActive,
    "Deleting" => .valueDeleting,
    "Deleted" => .valueDeleted,
    "ActivationFailed" => .valueActivationFailed,
    "DeletionFailed" => .valueDeletionFailed,
    "Transitioning" => .valueTransitioning,
    "Suspending" => .valueSuspending,
    "Suspended" => .valueSuspended,
    "Resuming" => .valueResuming,
    "FailingOver" => .valueFailingOver,
    "FailoverFailed" => .valueFailoverFailed,
    _ => throw ArgumentError('Unknown State value: $value'),
  };
}
