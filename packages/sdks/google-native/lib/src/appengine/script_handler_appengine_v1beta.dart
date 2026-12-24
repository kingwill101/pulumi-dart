// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Executes a script to handle the request that matches the URL pattern.
class const ScriptHandlerAppengineV1beta({
  /// Path to the script from the application root directory.
  final pulumi.Input<String?>? scriptPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scriptPath': ?scriptPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scriptPath: pulumi.decodeOptionalInput(
        map['scriptPath'],
        pulumi.decodeString,
      ),
    );
  }
}
