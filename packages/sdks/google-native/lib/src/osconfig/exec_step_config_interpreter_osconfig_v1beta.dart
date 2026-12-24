import 'package:pulumi/pulumi.dart' as pulumi;

/// The script interpreter to use to run the script. If no interpreter is specified the script will be executed directly, which will likely only succeed for scripts with [shebang lines] (https://en.wikipedia.org/wiki/Shebang_\(Unix\)).
enum ExecStepConfigInterpreterOsconfigV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  interpreterUnspecified("INTERPRETER_UNSPECIFIED"),
  none("NONE"),
  shell("SHELL"),
  powershell("POWERSHELL");

  static ExecStepConfigInterpreterOsconfigV1beta fromValue(String value) =>
      switch (value) {
        "INTERPRETER_UNSPECIFIED" => .interpreterUnspecified,
        "NONE" => .none,
        "SHELL" => .shell,
        "POWERSHELL" => .powershell,
        _ => throw ArgumentError(
          'Unknown ExecStepConfigInterpreterOsconfigV1beta value: $value',
        ),
      };
}
