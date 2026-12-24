import 'package:pulumi/pulumi.dart' as pulumi;

/// The operational state of auto export. InProgress indicates the export is running.  Disabling indicates the user has requested to disable the export but the disabling is still in progress. Disabled indicates auto export has been disabled.  DisableFailed indicates the disabling has failed.  Failed means the export was unable to continue, due to a fatal error.
enum AutoExportStatusType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInProgress("InProgress"),
  valueDisabling("Disabling"),
  valueDisabled("Disabled"),
  valueDisableFailed("DisableFailed"),
  valueFailed("Failed");

  static AutoExportStatusType fromValue(String value) => switch (value) {
    "InProgress" => .valueInProgress,
    "Disabling" => .valueDisabling,
    "Disabled" => .valueDisabled,
    "DisableFailed" => .valueDisableFailed,
    "Failed" => .valueFailed,
    _ => throw ArgumentError('Unknown AutoExportStatusType value: $value'),
  };
}
