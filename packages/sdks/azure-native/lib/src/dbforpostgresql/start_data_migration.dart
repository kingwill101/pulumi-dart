import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if data migration must start right away.
enum StartDataMigration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("True"),
  false_("False");

  static StartDataMigration fromValue(String value) => switch (value) {
    "True" => .true_,
    "False" => .false_,
    _ => throw ArgumentError('Unknown StartDataMigration value: $value'),
  };
}
