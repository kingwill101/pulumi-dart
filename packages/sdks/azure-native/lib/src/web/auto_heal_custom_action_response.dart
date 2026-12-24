// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom action to be executed
/// when an auto heal rule is triggered.
class const AutoHealCustomActionResponse({
  /// Executable to be run.
  final pulumi.Input<String?>? exe,

  /// Parameters for the executable.
  final pulumi.Input<String?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exe': ?exe, 'parameters': ?parameters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exe: pulumi.decodeOptionalInput(map['exe'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
    );
  }
}
