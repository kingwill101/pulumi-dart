import 'package:pulumi/pulumi.dart' as pulumi;

/// Workspace type.
enum AdditionalWorkspaceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sentinel("Sentinel");

  static AdditionalWorkspaceType fromValue(String value) => switch (value) {
    "Sentinel" => .sentinel,
    _ => throw ArgumentError('Unknown AdditionalWorkspaceType value: $value'),
  };
}
