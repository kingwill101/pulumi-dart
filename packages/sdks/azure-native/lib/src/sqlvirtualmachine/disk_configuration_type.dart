import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk configuration to apply to SQL Server.
enum DiskConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nEW("NEW"),
  eXTEND("EXTEND"),
  aDD("ADD");

  static DiskConfigurationType fromValue(String value) => switch (value) {
    "NEW" => .nEW,
    "EXTEND" => .eXTEND,
    "ADD" => .aDD,
    _ => throw ArgumentError('Unknown DiskConfigurationType value: $value'),
  };
}
