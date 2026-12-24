// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_enterprise_secrets.dart';

/// {@template pulumi_cloudbuild_v1_github_enterprise_config_args_doc}
/// The set of arguments for GithubEnterpriseConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v1_github_enterprise_config_args_doc}
class const GithubEnterpriseConfigArgs({
  /// The GitHub app id of the Cloud Build app on the GitHub Enterprise server.
  required final pulumi.Input<String> appId,

  /// Name to display for this config.
  final pulumi.Input<String?>? displayName,

  /// Optional. The ID to use for the GithubEnterpriseConfig, which will become the final component of the GithubEnterpriseConfig's resource name. ghe_config_id must meet the following requirements: + They must contain only alphanumeric characters and dashes. + They can be 1-64 characters long. + They must begin and end with an alphanumeric character
  final pulumi.Input<String?>? gheConfigId,

  /// The URL of the github enterprise host the configuration is for.
  final pulumi.Input<String?>? hostUrl,
  final pulumi.Input<String?>? location,

  /// Optional. The full resource name for the GitHubEnterpriseConfig For example: "projects/{$project_id}/locations/{$location_id}/githubEnterpriseConfigs/{$config_id}"
  final pulumi.Input<String?>? name,

  /// Optional. The network to be used when reaching out to the GitHub Enterprise server. The VPC network must be enabled for private service connection. This should be set if the GitHub Enterprise server is hosted on-premises and not reachable by public internet. If this field is left empty, no network peering will occur and calls to the GitHub Enterprise server will be made over the public internet. Must be in the format `projects/{project}/global/networks/{network}`, where {project} is a project number or id and {network} is the name of a VPC network in the project.
  final pulumi.Input<String?>? peeredNetwork,
  final pulumi.Input<String?>? project,

  /// ID of the project.
  final pulumi.Input<String?>? projectId,

  /// Names of secrets in Secret Manager.
  final pulumi.Input<GitHubEnterpriseSecrets?>? secrets,

  /// Optional. SSL certificate to use for requests to GitHub Enterprise.
  final pulumi.Input<String?>? sslCa,

  /// The key that should be attached to webhook calls to the ReceiveWebhook endpoint.
  final pulumi.Input<String?>? webhookKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'displayName': ?displayName,
      'gheConfigId': ?gheConfigId,
      'hostUrl': ?hostUrl,
      'location': ?location,
      'name': ?name,
      'peeredNetwork': ?peeredNetwork,
      'project': ?project,
      'projectId': ?projectId,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubEnterpriseSecrets,
            Map<String, dynamic>
          >(secrets, (value) => value.toMap()),
      'sslCa': ?sslCa,
      'webhookKey': ?webhookKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gheConfigId: pulumi.decodeOptionalInput(
        map['gheConfigId'],
        pulumi.decodeString,
      ),
      hostUrl: pulumi.decodeOptionalInput(map['hostUrl'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peeredNetwork: pulumi.decodeOptionalInput(
        map['peeredNetwork'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeOptionalObjectInput(
        map['secrets'],
        GitHubEnterpriseSecrets.fromMap,
      ),
      sslCa: pulumi.decodeOptionalInput(map['sslCa'], pulumi.decodeString),
      webhookKey: pulumi.decodeOptionalInput(
        map['webhookKey'],
        pulumi.decodeString,
      ),
    );
  }
}
