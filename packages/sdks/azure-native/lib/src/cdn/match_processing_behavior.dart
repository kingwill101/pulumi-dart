import 'package:pulumi/pulumi.dart' as pulumi;

/// If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
enum MatchProcessingBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  continue_("Continue"),
  stop("Stop");

  static MatchProcessingBehavior fromValue(String value) => switch (value) {
    "Continue" => .continue_,
    "Stop" => .stop,
    _ => throw ArgumentError('Unknown MatchProcessingBehavior value: $value'),
  };
}
