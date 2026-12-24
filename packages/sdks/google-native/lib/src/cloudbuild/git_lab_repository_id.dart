// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GitLabRepositoryId identifies a specific repository hosted on GitLab.com or GitLabEnterprise
class const GitLabRepositoryId({
  /// Identifier for the repository. example: "namespace/project-slug", namespace is usually the username or group ID
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
