// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Runs a script through an interpreter.
class const SoftwareRecipeStepRunScriptResponse({
  /// Return codes that indicate that the software installed or updated successfully. Behaviour defaults to [0]
  required final pulumi.Input<List<int>> allowedExitCodes,

  /// The script interpreter to use to run the script. If no interpreter is specified the script is executed directly, which likely only succeed for scripts with [shebang lines](https://en.wikipedia.org/wiki/Shebang_\(Unix\)).
  required final pulumi.Input<String> interpreter,

  /// The shell script to be executed.
  required final pulumi.Input<String> script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedExitCodes': allowedExitCodes,
      'interpreter': interpreter,
      'script': script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedExitCodes: pulumi.decodeInput(
        map['allowedExitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      interpreter: pulumi.decodeInput(map['interpreter'], pulumi.decodeString),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
    );
  }
}
