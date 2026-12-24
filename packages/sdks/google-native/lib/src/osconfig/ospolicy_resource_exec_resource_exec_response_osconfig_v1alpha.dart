// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_response_osconfig_v1alpha.dart';

/// A file or script to execute.
class const OSPolicyResourceExecResourceExecResponseOsconfigV1alpha({
  /// Optional arguments to pass to the source during execution.
  required final pulumi.Input<List<String>> args,

  /// A remote or local file.
  required final pulumi.Input<OSPolicyResourceFileResponseOsconfigV1alpha> file,

  /// The script interpreter to use.
  required final pulumi.Input<String> interpreter,

  /// Only recorded for enforce Exec. Path to an output file (that is created by this Exec) whose content will be recorded in OSPolicyResourceCompliance after a successful run. Absence or failure to read this file will result in this ExecResource being non-compliant. Output file size is limited to 100K bytes.
  required final pulumi.Input<String> outputFilePath,

  /// An inline script. The size of the script is limited to 32KiB.
  required final pulumi.Input<String> script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'file':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'interpreter': interpreter,
      'outputFilePath': outputFilePath,
      'script': script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      file: pulumi.decodeObjectInput(
        map['file'],
        OSPolicyResourceFileResponseOsconfigV1alpha.fromMap,
      ),
      interpreter: pulumi.decodeInput(map['interpreter'], pulumi.decodeString),
      outputFilePath: pulumi.decodeInput(
        map['outputFilePath'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
    );
  }
}
