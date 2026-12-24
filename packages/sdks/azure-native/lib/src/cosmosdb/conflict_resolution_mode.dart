import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the conflict resolution mode.
enum ConflictResolutionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLastWriterWins("LastWriterWins"),
  valueCustom("Custom");

  static ConflictResolutionMode fromValue(String value) => switch (value) {
    "LastWriterWins" => .valueLastWriterWins,
    "Custom" => .valueCustom,
    _ => throw ArgumentError('Unknown ConflictResolutionMode value: $value'),
  };
}
