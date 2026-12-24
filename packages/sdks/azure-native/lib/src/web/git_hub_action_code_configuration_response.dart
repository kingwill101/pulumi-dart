// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The GitHub action code configuration.
class const GitHubActionCodeConfigurationResponse({
  /// Runtime stack is used to determine the workflow file content for code base apps.
  final pulumi.Input<String?>? runtimeStack,

  /// Runtime version is used to determine what build version to set in the workflow file.
  final pulumi.Input<String?>? runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'runtimeStack': ?runtimeStack,
      'runtimeVersion': ?runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runtimeStack: pulumi.decodeOptionalInput(
        map['runtimeStack'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
