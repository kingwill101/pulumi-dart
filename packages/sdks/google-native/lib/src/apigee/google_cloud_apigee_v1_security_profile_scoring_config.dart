// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Security configurations to manage scoring.
class const GoogleCloudApigeeV1SecurityProfileScoringConfig({
  /// Description of the config.
  final pulumi.Input<String?>? description,

  /// Path of the component config used for scoring.
  final pulumi.Input<String?>? scorePath,

  /// Title of the config.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'scorePath': ?scorePath,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      scorePath: pulumi.decodeOptionalInput(
        map['scorePath'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
