// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_integrations_git_lab_instance_args_doc}
/// The set of arguments for GitLabInstance.
/// {@endtemplate}
/// {@macro pulumi_api_integrations_git_lab_instance_args_doc}
class GitLabInstanceArgs {
  /// The GitLab instance identifier
  final pulumi.Input<String?>? instanceId;
  /// A display name for the instance, unique within the organization. At most 64 characters.
  final pulumi.Input<String> name;
  /// The application ID of a confidential GitLab OAuth application on the instance with the 'api' and 'read_user' scopes. Cannot be changed after registration.
  final pulumi.Input<String> oauthClientId;
  /// The secret of the GitLab OAuth application. Stored encrypted and never returned.
  final pulumi.Input<String> oauthClientSecret;
  /// The organization name
  final pulumi.Input<String> orgName;
  /// The web URL of the GitLab instance (e.g. 'https://gitlab.example.com'). Must use https, and must not contain credentials, a query or a fragment. A path is kept for instances served under a relative URL root.
  final pulumi.Input<String> url;

  /// Creates a new [GitLabInstanceArgs].
  /// [instanceId] The GitLab instance identifier
  /// [name] A display name for the instance, unique within the organization. At most 64 characters.
  /// [oauthClientId] The application ID of a confidential GitLab OAuth application on the instance with the 'api' and 'read_user' scopes. Cannot be changed after registration.
  /// [oauthClientSecret] The secret of the GitLab OAuth application. Stored encrypted and never returned.
  /// [orgName] The organization name
  /// [url] The web URL of the GitLab instance (e.g. 'https://gitlab.example.com'). Must use https, and must not contain credentials, a query or a fragment. A path is kept for instances served under a relative URL root.
  const GitLabInstanceArgs({
    this.instanceId,
    required this.name,
    required this.oauthClientId,
    required this.oauthClientSecret,
    required this.orgName,
    required this.url,
  });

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

  factory GitLabInstanceArgs.fromMap(Map<String, dynamic> map) {
    return GitLabInstanceArgs(
      instanceId: (() { final guardedValue = map['instanceId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: pulumi.Input.fromValue(map['name'] as String),
      oauthClientId: pulumi.Input.fromValue(map['oauthClientId'] as String),
      oauthClientSecret: pulumi.Input.fromValue(map['oauthClientSecret'] as String),
      orgName: pulumi.Input.fromValue(map['orgName'] as String),
      url: pulumi.Input.fromValue(map['url'] as String),
    );
  }
}
