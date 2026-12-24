import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the managed instance administrator.
enum ManagedInstanceAdministratorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActiveDirectory("ActiveDirectory");

  static ManagedInstanceAdministratorType fromValue(String value) =>
      switch (value) {
        "ActiveDirectory" => .valueActiveDirectory,
        _ => throw ArgumentError(
          'Unknown ManagedInstanceAdministratorType value: $value',
        ),
      };
}
