// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryVirtualRepositoryConfigUpstreamPolicy({
  /// The user-provided ID of the upstream policy.
  required final pulumi.Input<String> id,

  /// Entries with a greater priority value take precedence in the pull order.
  required final pulumi.Input<int> priority,

  /// A reference to the repository resource, for example:
  /// "projects/p1/locations/us-central1/repository/repo1".
  required final pulumi.Input<String> repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'priority': priority,
      'repository': repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
    );
  }
}
