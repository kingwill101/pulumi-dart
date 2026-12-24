// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_exec_resource_exec_interpreter.dart';
import 'ospolicy_resource_file.dart';

/// A file or script to execute.
class const OSPolicyResourceExecResourceExec({
  /// Optional arguments to pass to the source during execution.
  final pulumi.Input<List<String>?>? args,

  /// A remote or local file.
  final pulumi.Input<OSPolicyResourceFile?>? file,

  /// The script interpreter to use.
  required final pulumi.Input<OSPolicyResourceExecResourceExecInterpreter>
  interpreter,

  /// Only recorded for enforce Exec. Path to an output file (that is created by this Exec) whose content will be recorded in OSPolicyResourceCompliance after a successful run. Absence or failure to read this file will result in this ExecResource being non-compliant. Output file size is limited to 100K bytes.
  final pulumi.Input<String?>? outputFilePath,

  /// An inline script. The size of the script is limited to 32KiB.
  final pulumi.Input<String?>? script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'interpreter':
          pulumi.Input.mapInputValue<
            OSPolicyResourceExecResourceExecInterpreter,
            String
          >(interpreter, (value) => value.wireValue),
      'outputFilePath': ?outputFilePath,
      'script': ?script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        OSPolicyResourceFile.fromMap,
      ),
      interpreter: pulumi.decodeEnumInput(
        map['interpreter'],
        OSPolicyResourceExecResourceExecInterpreter.fromValue,
      ),
      outputFilePath: pulumi.decodeOptionalInput(
        map['outputFilePath'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
    );
  }
}
