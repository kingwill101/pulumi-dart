import 'package:pulumi/pulumi.dart' as pulumi;

/// Overall update state of the stamp.
enum UpdateSummariesPropertiesState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAppliedSuccessfully("AppliedSuccessfully"),
  valueUpdateAvailable("UpdateAvailable"),
  valueUpdateInProgress("UpdateInProgress"),
  valueUpdateFailed("UpdateFailed"),
  valueNeedsAttention("NeedsAttention"),
  valuePreparationInProgress("PreparationInProgress"),
  valuePreparationFailed("PreparationFailed");

  static UpdateSummariesPropertiesState fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "AppliedSuccessfully" => .valueAppliedSuccessfully,
        "UpdateAvailable" => .valueUpdateAvailable,
        "UpdateInProgress" => .valueUpdateInProgress,
        "UpdateFailed" => .valueUpdateFailed,
        "NeedsAttention" => .valueNeedsAttention,
        "PreparationInProgress" => .valuePreparationInProgress,
        "PreparationFailed" => .valuePreparationFailed,
        _ => throw ArgumentError(
          'Unknown UpdateSummariesPropertiesState value: $value',
        ),
      };
}
