import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The script interpreter to use.
enum OSPolicyResourceExecResourceExecInterpreter(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  interpreterUnspecified("INTERPRETER_UNSPECIFIED"),
  none("NONE"),
  shell("SHELL"),
  powershell("POWERSHELL");

  static OSPolicyResourceExecResourceExecInterpreter fromValue(String value) =>
      switch (value) {
        "INTERPRETER_UNSPECIFIED" => .interpreterUnspecified,
        "NONE" => .none,
        "SHELL" => .shell,
        "POWERSHELL" => .powershell,
        _ => throw ArgumentError(
          'Unknown OSPolicyResourceExecResourceExecInterpreter value: $value',
        ),
      };
}
