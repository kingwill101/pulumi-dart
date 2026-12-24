// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_integrations_custom_vcsintegration_args_doc}
/// The set of arguments for CustomVCSIntegration.
/// {@endtemplate}
/// {@macro pulumi_api_integrations_custom_vcsintegration_args_doc}
class const CustomVCSIntegrationArgs({
  /// URL prefix for repositories covered by this integration (e.g. 'https://gitea.example.com/myorg'). Used to match repositories to integrations.
  required final pulumi.Input<String> baseUrl,

  /// ESC environment reference in 'project/envName' format containing VCS credentials (e.g. SSH keys, access tokens) used for repository operations
  required final pulumi.Input<String> environment,

  /// The custom VCS integration identifier
  final pulumi.Input<String?>? integrationId,

  /// Human-readable name for the integration, unique within the organization (e.g. 'Gitea Production')
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// Version control system type. Defaults to 'git' if not specified.
  final pulumi.Input<String?>? vcsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUrl': baseUrl,
      'environment': environment,
      'integrationId': ?integrationId,
      'name': name,
      'orgName': orgName,
      'vcsType': ?vcsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseUrl: pulumi.decodeInput(map['baseUrl'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      integrationId: pulumi.decodeOptionalInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      vcsType: pulumi.decodeOptionalInput(map['vcsType'], pulumi.decodeString),
    );
  }
}
