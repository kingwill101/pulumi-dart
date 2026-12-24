// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_client_secret_response.dart';

/// Factory's GitHub repo information.
class const FactoryGitHubConfigurationResponse({
  /// Account name.
  required final pulumi.Input<String> accountName,

  /// GitHub bring your own app client id.
  final pulumi.Input<String?>? clientId,

  /// GitHub bring your own app client secret information.
  final pulumi.Input<GitHubClientSecretResponse?>? clientSecret,

  /// Collaboration branch.
  required final pulumi.Input<String> collaborationBranch,

  /// Disable manual publish operation in ADF studio to favor automated publish.
  final pulumi.Input<bool?>? disablePublish,

  /// GitHub Enterprise host name. For example: `https://github.mydomain.com`
  final pulumi.Input<String?>? hostName,

  /// Last commit id.
  final pulumi.Input<String?>? lastCommitId,

  /// Repository name.
  required final pulumi.Input<String> repositoryName,

  /// Root folder.
  required final pulumi.Input<String> rootFolder,

  /// Type of repo configuration.
  /// Expected value is 'FactoryGitHubConfiguration'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'clientId': ?clientId,
      'clientSecret':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubClientSecretResponse,
            Map<String, dynamic>
          >(clientSecret, (value) => value.toMap()),
      'collaborationBranch': collaborationBranch,
      'disablePublish': ?disablePublish,
      'hostName': ?hostName,
      'lastCommitId': ?lastCommitId,
      'repositoryName': repositoryName,
      'rootFolder': rootFolder,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalObjectInput(
        map['clientSecret'],
        GitHubClientSecretResponse.fromMap,
      ),
      collaborationBranch: pulumi.decodeInput(
        map['collaborationBranch'],
        pulumi.decodeString,
      ),
      disablePublish: pulumi.decodeOptionalInput(
        map['disablePublish'],
        pulumi.decodeBool,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      lastCommitId: pulumi.decodeOptionalInput(
        map['lastCommitId'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      rootFolder: pulumi.decodeInput(map['rootFolder'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
