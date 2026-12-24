import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the extension is enabled.
enum IsEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("True"),
  false_("False");

  static IsEnabled fromValue(String value) => switch (value) {
    "True" => .true_,
    "False" => .false_,
    _ => throw ArgumentError('Unknown IsEnabled value: $value'),
  };
}
