import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if databases on the target server can be overwritten when already present. If set to 'False', when the migration workflow detects that the database already exists on the target server, it will wait for a confirmation.
enum OverwriteDatabasesOnTargetServer(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("True"),
  false_("False");

  static OverwriteDatabasesOnTargetServer fromValue(String value) =>
      switch (value) {
        "True" => .true_,
        "False" => .false_,
        _ => throw ArgumentError(
          'Unknown OverwriteDatabasesOnTargetServer value: $value',
        ),
      };
}
