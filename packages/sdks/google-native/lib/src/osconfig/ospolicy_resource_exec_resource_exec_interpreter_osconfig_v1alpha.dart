import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The script interpreter to use.
enum OSPolicyResourceExecResourceExecInterpreterOsconfigV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  interpreterUnspecified("INTERPRETER_UNSPECIFIED"),
  none("NONE"),
  shell("SHELL"),
  powershell("POWERSHELL");

  static OSPolicyResourceExecResourceExecInterpreterOsconfigV1alpha fromValue(
    String value,
  ) => switch (value) {
    "INTERPRETER_UNSPECIFIED" => .interpreterUnspecified,
    "NONE" => .none,
    "SHELL" => .shell,
    "POWERSHELL" => .powershell,
    _ => throw ArgumentError(
      'Unknown OSPolicyResourceExecResourceExecInterpreterOsconfigV1alpha value: $value',
    ),
  };
}
