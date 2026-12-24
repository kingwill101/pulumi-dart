import 'package:pulumi/pulumi.dart' as pulumi;

/// Remote support access level.
enum RemoteSupportAccessLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  diagnostics("Diagnostics"),
  diagnosticsAndRepair("DiagnosticsAndRepair");

  static RemoteSupportAccessLevel fromValue(String value) => switch (value) {
    "None" => .none,
    "Diagnostics" => .diagnostics,
    "DiagnosticsAndRepair" => .diagnosticsAndRepair,
    _ => throw ArgumentError('Unknown RemoteSupportAccessLevel value: $value'),
  };
}
