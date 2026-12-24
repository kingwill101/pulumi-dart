import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of repair action (replace, restart, reimage) that will be used for repairing unhealthy virtual machines in the scale set. Default value is replace.
enum RepairAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  replace("Replace"),
  restart("Restart"),
  reimage("Reimage");

  static RepairAction fromValue(String value) => switch (value) {
    "Replace" => .replace,
    "Restart" => .restart,
    "Reimage" => .reimage,
    _ => throw ArgumentError('Unknown RepairAction value: $value'),
  };
}
