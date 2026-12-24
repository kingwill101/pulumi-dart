// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionImageConfig({
  /// Parameters to pass to the container image.
  final pulumi.Input<List<String>?>? commands,

  /// Entry point to your application.
  final pulumi.Input<List<String>?>? entryPoints,

  /// Working directory for the container image.
  final pulumi.Input<String?>? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'entryPoints': ?entryPoints,
      'workingDirectory': ?workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      entryPoints: pulumi.decodeOptionalInput(
        map['entryPoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workingDirectory: pulumi.decodeOptionalInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
