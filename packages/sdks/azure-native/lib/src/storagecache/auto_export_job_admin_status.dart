import 'package:pulumi/pulumi.dart' as pulumi;

/// The administrative status of the auto export job. Possible values: 'Enable', 'Disable'. Passing in a value of 'Disable' will disable the current active auto export job. By default it is set to 'Enable'.
enum AutoExportJobAdminStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnable("Enable"),
  valueDisable("Disable");

  static AutoExportJobAdminStatus fromValue(String value) => switch (value) {
    "Enable" => .valueEnable,
    "Disable" => .valueDisable,
    _ => throw ArgumentError('Unknown AutoExportJobAdminStatus value: $value'),
  };
}
