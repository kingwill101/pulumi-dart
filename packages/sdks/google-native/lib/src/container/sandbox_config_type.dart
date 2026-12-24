import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the sandbox to use for the node.
enum SandboxConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  gvisor("GVISOR");

  static SandboxConfigType fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "GVISOR" => .gvisor,
    _ => throw ArgumentError('Unknown SandboxConfigType value: $value'),
  };
}
