import 'package:pulumi/pulumi.dart' as pulumi;

/// Term Commitment Type
enum TermCommitmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  trial("Trial"),
  timed("Timed");

  static TermCommitmentType fromValue(String value) => switch (value) {
    "None" => .none,
    "Trial" => .trial,
    "Timed" => .timed,
    _ => throw ArgumentError('Unknown TermCommitmentType value: $value'),
  };
}
