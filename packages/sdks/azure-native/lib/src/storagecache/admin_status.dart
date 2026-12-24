import 'package:pulumi/pulumi.dart' as pulumi;

/// The administrative status of the auto import job. Possible values: 'Enable', 'Disable'. Passing in a value of 'Disable' will disable the current active auto import job. By default it is set to 'Enable'.
enum AdminStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnable("Enable"),
  valueDisable("Disable");

  static AdminStatus fromValue(String value) => switch (value) {
    "Enable" => .valueEnable,
    "Disable" => .valueDisable,
    _ => throw ArgumentError('Unknown AdminStatus value: $value'),
  };
}
