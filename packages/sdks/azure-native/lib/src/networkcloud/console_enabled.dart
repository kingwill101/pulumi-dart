import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator of whether the console access is enabled.
enum ConsoleEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static ConsoleEnabled fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown ConsoleEnabled value: $value'),
  };
}
