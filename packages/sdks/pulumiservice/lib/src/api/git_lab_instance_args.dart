// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_integrations_git_lab_instance_args_doc}
/// The set of arguments for GitLabInstance.
/// {@endtemplate}
/// {@macro pulumi_api_integrations_git_lab_instance_args_doc}
class const GitLabInstanceArgs({
  /// The GitLab instance identifier
  final pulumi.Input<String?>? instanceId,

  /// A display name for the instance, unique within the organization. At most 64 characters.
  required final pulumi.Input<String> name,

  /// The application ID of a confidential GitLab OAuth application on the instance with the 'api' and 'read_user' scopes. Cannot be changed after registration.
  required final pulumi.Input<String> oauthClientId,

  /// The secret of the GitLab OAuth application. Stored encrypted and never returned.
  required final pulumi.Input<String> oauthClientSecret,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The web URL of the GitLab instance (e.g. 'https://gitlab.example.com'). Must use https, and must not contain credentials, a query or a fragment. A path is kept for instances served under a relative URL root.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': ?instanceId,
      'name': name,
      'oauthClientId': oauthClientId,
      'oauthClientSecret': oauthClientSecret,
      'orgName': orgName,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      oauthClientId: pulumi.decodeInput(
        map['oauthClientId'],
        pulumi.decodeString,
      ),
      oauthClientSecret: pulumi.decodeInput(
        map['oauthClientSecret'],
        pulumi.decodeString,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
