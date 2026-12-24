// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Executes an artifact or local file.
class const SoftwareRecipeStepExecFile({
  /// Defaults to [0]. A list of possible return values that the program can return to indicate a success.
  final pulumi.Input<List<int>?>? allowedExitCodes,

  /// Arguments to be passed to the provided executable.
  final pulumi.Input<List<String>?>? args,

  /// The id of the relevant artifact in the recipe.
  final pulumi.Input<String?>? artifactId,

  /// The absolute path of the file on the local filesystem.
  final pulumi.Input<String?>? localPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedExitCodes': ?allowedExitCodes,
      'args': ?args,
      'artifactId': ?artifactId,
      'localPath': ?localPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedExitCodes: pulumi.decodeOptionalInput(
        map['allowedExitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      artifactId: pulumi.decodeOptionalInput(
        map['artifactId'],
        pulumi.decodeString,
      ),
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
    );
  }
}
