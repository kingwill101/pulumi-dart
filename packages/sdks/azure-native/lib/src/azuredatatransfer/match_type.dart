import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the text matching condition for text comparison. For more detail please refer to the MatchType model.
enum MatchType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  partial("Partial"),
  complete("Complete");

  static MatchType fromValue(String value) => switch (value) {
    "Partial" => .partial,
    "Complete" => .complete,
    _ => throw ArgumentError('Unknown MatchType value: $value'),
  };
}
