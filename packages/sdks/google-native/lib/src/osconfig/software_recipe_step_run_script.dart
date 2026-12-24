// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_recipe_step_run_script_interpreter.dart';

/// Runs a script through an interpreter.
class const SoftwareRecipeStepRunScript({
  /// Return codes that indicate that the software installed or updated successfully. Behaviour defaults to [0]
  final pulumi.Input<List<int>?>? allowedExitCodes,

  /// The script interpreter to use to run the script. If no interpreter is specified the script is executed directly, which likely only succeed for scripts with [shebang lines](https://en.wikipedia.org/wiki/Shebang_\(Unix\)).
  final pulumi.Input<SoftwareRecipeStepRunScriptInterpreter?>? interpreter,

  /// The shell script to be executed.
  required final pulumi.Input<String> script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedExitCodes': ?allowedExitCodes,
      'interpreter':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareRecipeStepRunScriptInterpreter,
            String
          >(interpreter, (value) => value.wireValue),
      'script': script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedExitCodes: pulumi.decodeOptionalInput(
        map['allowedExitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      interpreter: pulumi.decodeEnumOptionalInput(
        map['interpreter'],
        SoftwareRecipeStepRunScriptInterpreter.fromValue,
      ),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
    );
  }
}
