import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the sandbox to use for the node.
enum SandboxConfigTypeContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  gvisor("GVISOR");

  static SandboxConfigTypeContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "UNSPECIFIED" => .unspecified,
        "GVISOR" => .gvisor,
        _ => throw ArgumentError(
          'Unknown SandboxConfigTypeContainerV1beta1 value: $value',
        ),
      };
}
