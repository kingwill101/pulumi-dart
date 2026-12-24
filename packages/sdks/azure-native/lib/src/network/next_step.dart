import 'package:pulumi/pulumi.dart' as pulumi;

/// Next step after rule is evaluated. Current supported behaviors are 'Continue'(to next rule) and 'Terminate'.
enum NextStep(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueContinue("Continue"),
  valueTerminate("Terminate");

  static NextStep fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Continue" => .valueContinue,
    "Terminate" => .valueTerminate,
    _ => throw ArgumentError('Unknown NextStep value: $value'),
  };
}
