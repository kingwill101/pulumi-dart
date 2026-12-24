import 'package:pulumi/pulumi.dart' as pulumi;

/// Data types sent to workspace.
enum AdditionalWorkspaceDataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  alerts("Alerts"),
  rawEvents("RawEvents");

  static AdditionalWorkspaceDataType fromValue(String value) => switch (value) {
    "Alerts" => .alerts,
    "RawEvents" => .rawEvents,
    _ => throw ArgumentError(
      'Unknown AdditionalWorkspaceDataType value: $value',
    ),
  };
}
