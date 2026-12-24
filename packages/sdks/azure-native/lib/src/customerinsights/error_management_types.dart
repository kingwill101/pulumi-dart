import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of error management to use for the mapping.
enum ErrorManagementTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRejectAndContinue("RejectAndContinue"),
  valueStopImport("StopImport"),
  valueRejectUntilLimit("RejectUntilLimit");

  static ErrorManagementTypes fromValue(String value) => switch (value) {
    "RejectAndContinue" => .valueRejectAndContinue,
    "StopImport" => .valueStopImport,
    "RejectUntilLimit" => .valueRejectUntilLimit,
    _ => throw ArgumentError('Unknown ErrorManagementTypes value: $value'),
  };
}
