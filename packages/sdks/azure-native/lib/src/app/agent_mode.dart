import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of the action
enum AgentMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autonomous("Autonomous"),
  review("Review"),
  readOnly("ReadOnly");

  static AgentMode fromValue(String value) => switch (value) {
    "Autonomous" => .autonomous,
    "Review" => .review,
    "ReadOnly" => .readOnly,
    _ => throw ArgumentError('Unknown AgentMode value: $value'),
  };
}
