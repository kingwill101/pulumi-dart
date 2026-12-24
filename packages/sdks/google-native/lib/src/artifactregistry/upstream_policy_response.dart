// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Artifact policy configuration for the repository contents.
class const UpstreamPolicyResponse({
  /// Entries with a greater priority value take precedence in the pull order.
  required final pulumi.Input<int> priority,

  /// A reference to the repository resource, for example: `projects/p1/locations/us-central1/repositories/repo1`.
  required final pulumi.Input<String> repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'priority': priority, 'repository': repository};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
    );
  }
}
