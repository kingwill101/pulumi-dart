// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebhookScopeConfiguration({
  /// The domain of the GitHub Enterprise organization. Required if your project's source type is GITHUB_ENTERPRISE.
  final pulumi.Input<String?>? domain,

  /// Name of the enterprise, organization, or GitLab group.
  required final pulumi.Input<String> name,

  /// Scope of the webhook. Valid values: `GITHUB_ORGANIZATION`, `GITHUB_GLOBAL`, `GITLAB_GROUP`.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': ?domain, 'name': name, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
