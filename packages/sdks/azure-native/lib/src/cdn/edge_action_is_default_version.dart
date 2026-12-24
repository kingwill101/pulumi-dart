import 'package:pulumi/pulumi.dart' as pulumi;

/// The active state
enum EdgeActionIsDefaultVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("True"),
  false_("False");

  static EdgeActionIsDefaultVersion fromValue(String value) => switch (value) {
    "True" => .true_,
    "False" => .false_,
    _ => throw ArgumentError(
      'Unknown EdgeActionIsDefaultVersion value: $value',
    ),
  };
}
