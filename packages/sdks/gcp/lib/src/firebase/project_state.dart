// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Project resources.
class const ProjectState({
  /// The GCP project display name
  final pulumi.Input<String?>? displayName,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The number of the Google Project that Firebase is enabled on.
  final pulumi.Input<String?>? projectNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'project': ?project,
      'projectNumber': ?projectNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      projectNumber: pulumi.decodeOptionalInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
