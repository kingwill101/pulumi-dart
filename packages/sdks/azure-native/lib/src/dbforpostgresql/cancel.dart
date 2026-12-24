import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if cancel must be triggered for the entire migration.
enum Cancel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("True"),
  false_("False");

  static Cancel fromValue(String value) => switch (value) {
    "True" => .true_,
    "False" => .false_,
    _ => throw ArgumentError('Unknown Cancel value: $value'),
  };
}
