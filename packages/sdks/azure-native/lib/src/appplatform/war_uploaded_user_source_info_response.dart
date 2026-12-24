// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Uploaded War binary for a deployment
class const WarUploadedUserSourceInfoResponse({
  /// JVM parameter
  final pulumi.Input<String?>? jvmOptions,

  /// Relative path of the storage which stores the source
  final pulumi.Input<String?>? relativePath,

  /// Runtime version of the war file
  final pulumi.Input<String?>? runtimeVersion,

  /// Server version, currently only Apache Tomcat is supported
  final pulumi.Input<String?>? serverVersion,

  /// Type of the source uploaded
  /// Expected value is 'War'.
  required final pulumi.Input<String> type,

  /// Version of the source
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jvmOptions': ?jvmOptions,
      'relativePath': ?relativePath,
      'runtimeVersion': ?runtimeVersion,
      'serverVersion': ?serverVersion,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jvmOptions: pulumi.decodeOptionalInput(
        map['jvmOptions'],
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
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
