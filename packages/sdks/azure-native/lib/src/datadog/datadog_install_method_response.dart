// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatadogInstallMethodResponse({
  /// The installer version.
  final pulumi.Input<String?>? installerVersion,

  /// The tool.
  final pulumi.Input<String?>? tool,

  /// The tool version.
  final pulumi.Input<String?>? toolVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installerVersion': ?installerVersion,
      'tool': ?tool,
      'toolVersion': ?toolVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installerVersion: pulumi.decodeOptionalInput(
        map['installerVersion'],
        pulumi.decodeString,
      ),
      tool: pulumi.decodeOptionalInput(map['tool'], pulumi.decodeString),
      toolVersion: pulumi.decodeOptionalInput(
        map['toolVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
