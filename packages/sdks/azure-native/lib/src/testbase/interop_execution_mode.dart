import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how the first party applications should be inter-operated with user's application.
enum InteropExecutionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFirstPartyAppWithTests("firstPartyAppWithTests"),
  valueFirstPartyApp("firstPartyApp");

  static InteropExecutionMode fromValue(String value) => switch (value) {
    "firstPartyAppWithTests" => .valueFirstPartyAppWithTests,
    "firstPartyApp" => .valueFirstPartyApp,
    _ => throw ArgumentError('Unknown InteropExecutionMode value: $value'),
  };
}
