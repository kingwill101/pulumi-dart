// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Artifact policy configuration for the repository contents.
class const UpstreamPolicy({
  /// The user-provided ID of the upstream policy.
  final pulumi.Input<String?>? id,

  /// Entries with a greater priority value take precedence in the pull order.
  final pulumi.Input<int?>? priority,

  /// A reference to the repository resource, for example: `projects/p1/locations/us-central1/repositories/repo1`.
  final pulumi.Input<String?>? repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'priority': ?priority,
      'repository': ?repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
    );
  }
}
