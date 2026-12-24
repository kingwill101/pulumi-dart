import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of backup, VM, SQL or HANA.
enum BackupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVM("VM"),
  valueSQL("SQL"),
  valueHANA("HANA");

  static BackupType fromValue(String value) => switch (value) {
    "VM" => .valueVM,
    "SQL" => .valueSQL,
    "HANA" => .valueHANA,
    _ => throw ArgumentError('Unknown BackupType value: $value'),
  };
}
