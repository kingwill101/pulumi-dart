// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings schema for the project
class const ProjectSettingsResponse({
  /// Default preferences to guide AI behaviors in this project.
  final pulumi.Input<String?>? behaviorPreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'behaviorPreferences': ?behaviorPreferences};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behaviorPreferences: pulumi.decodeOptionalInput(
        map['behaviorPreferences'],
        pulumi.decodeString,
      ),
    );
  }
}
