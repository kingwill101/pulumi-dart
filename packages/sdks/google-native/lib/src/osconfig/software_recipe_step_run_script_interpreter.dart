import 'package:pulumi/pulumi.dart' as pulumi;

/// The script interpreter to use to run the script. If no interpreter is specified the script is executed directly, which likely only succeed for scripts with [shebang lines](https://en.wikipedia.org/wiki/Shebang_\(Unix\)).
enum SoftwareRecipeStepRunScriptInterpreter(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  interpreterUnspecified("INTERPRETER_UNSPECIFIED"),
  shell("SHELL"),
  powershell("POWERSHELL");

  static SoftwareRecipeStepRunScriptInterpreter fromValue(String value) =>
      switch (value) {
        "INTERPRETER_UNSPECIFIED" => .interpreterUnspecified,
        "SHELL" => .shell,
        "POWERSHELL" => .powershell,
        _ => throw ArgumentError(
          'Unknown SoftwareRecipeStepRunScriptInterpreter value: $value',
        ),
      };
}
