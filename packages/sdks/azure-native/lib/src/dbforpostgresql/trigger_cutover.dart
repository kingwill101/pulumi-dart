import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if cutover must be triggered for the entire migration.
enum TriggerCutover(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("True"),
  false_("False");

  static TriggerCutover fromValue(String value) => switch (value) {
    "True" => .true_,
    "False" => .false_,
    _ => throw ArgumentError('Unknown TriggerCutover value: $value'),
  };
}
