// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuestPoliciesRecipeInstallStepScriptRun({
  /// Return codes that indicate that the software installed or updated successfully. Behaviour defaults to [0]
  final pulumi.Input<List<int>?>? allowedExitCodes,

  /// The script interpreter to use to run the script. If no interpreter is specified the script is executed directly,
  /// which likely only succeed for scripts with shebang lines.
  /// Possible values are: `SHELL`, `POWERSHELL`.
  final pulumi.Input<String?>? interpreter,

  /// The shell script to be executed.
  required final pulumi.Input<String> script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedExitCodes': ?allowedExitCodes,
      'interpreter': ?interpreter,
      'script': script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedExitCodes: pulumi.decodeOptionalInput(
        map['allowedExitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      interpreter: pulumi.decodeOptionalInput(
        map['interpreter'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
    );
  }
}
