// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcs_object_response_osconfig_v1beta.dart';

/// Common configurations for an ExecStep.
class const ExecStepConfigResponseOsconfigV1beta({
  /// Defaults to [0]. A list of possible return values that the execution can return to indicate a success.
  required final pulumi.Input<List<int>> allowedSuccessCodes,

  /// A Google Cloud Storage object containing the executable.
  required final pulumi.Input<GcsObjectResponseOsconfigV1beta> gcsObject,

  /// The script interpreter to use to run the script. If no interpreter is specified the script will be executed directly, which will likely only succeed for scripts with [shebang lines] (https://en.wikipedia.org/wiki/Shebang_\(Unix\)).
  required final pulumi.Input<String> interpreter,

  /// An absolute path to the executable on the VM.
  required final pulumi.Input<String> localPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedSuccessCodes': allowedSuccessCodes,
      'gcsObject':
          pulumi.Input.mapInputValue<
            GcsObjectResponseOsconfigV1beta,
            Map<String, dynamic>
          >(gcsObject, (value) => value.toMap()),
      'interpreter': interpreter,
      'localPath': localPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSuccessCodes: pulumi.decodeInput(
        map['allowedSuccessCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      gcsObject: pulumi.decodeObjectInput(
        map['gcsObject'],
        GcsObjectResponseOsconfigV1beta.fromMap,
      ),
      interpreter: pulumi.decodeInput(map['interpreter'], pulumi.decodeString),
      localPath: pulumi.decodeInput(map['localPath'], pulumi.decodeString),
    );
  }
}
