// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Uploaded Java source code binary for a deployment
class const SourceUploadedUserSourceInfoResponse({
  /// Selector for the artifact to be used for the deployment for multi-module projects. This should be
  /// the relative path to the target module/project.
  final pulumi.Input<String?>? artifactSelector,

  /// Relative path of the storage which stores the source
  final pulumi.Input<String?>? relativePath,

  /// Runtime version of the source file
  final pulumi.Input<String?>? runtimeVersion,

  /// Type of the source uploaded
  /// Expected value is 'Source'.
  required final pulumi.Input<String> type,

  /// Version of the source
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactSelector': ?artifactSelector,
      'relativePath': ?relativePath,
      'runtimeVersion': ?runtimeVersion,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactSelector: pulumi.decodeOptionalInput(
        map['artifactSelector'],
        pulumi.decodeString,
      ),
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
