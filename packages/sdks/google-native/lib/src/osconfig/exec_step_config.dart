// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_step_config_interpreter.dart';
import 'gcs_object.dart';

/// Common configurations for an ExecStep.
class const ExecStepConfig({
  /// Defaults to [0]. A list of possible return values that the execution can return to indicate a success.
  final pulumi.Input<List<int>?>? allowedSuccessCodes,

  /// A Cloud Storage object containing the executable.
  final pulumi.Input<GcsObject?>? gcsObject,

  /// The script interpreter to use to run the script. If no interpreter is specified the script will be executed directly, which will likely only succeed for scripts with [shebang lines] (https://en.wikipedia.org/wiki/Shebang_\(Unix\)).
  final pulumi.Input<ExecStepConfigInterpreter?>? interpreter,

  /// An absolute path to the executable on the VM.
  final pulumi.Input<String?>? localPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedSuccessCodes': ?allowedSuccessCodes,
      'gcsObject':
          ?pulumi.Input.mapOptionalInputValue<GcsObject, Map<String, dynamic>>(
            gcsObject,
            (value) => value.toMap(),
          ),
      'interpreter':
          ?pulumi.Input.mapOptionalInputValue<
            ExecStepConfigInterpreter,
            String
          >(interpreter, (value) => value.wireValue),
      'localPath': ?localPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSuccessCodes: pulumi.decodeOptionalInput(
        map['allowedSuccessCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      gcsObject: pulumi.decodeOptionalObjectInput(
        map['gcsObject'],
        GcsObject.fromMap,
      ),
      interpreter: pulumi.decodeEnumOptionalInput(
        map['interpreter'],
        ExecStepConfigInterpreter.fromValue,
      ),
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
    );
  }
}
