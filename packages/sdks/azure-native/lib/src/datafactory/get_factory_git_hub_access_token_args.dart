// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_client_secret.dart';

/// {@template pulumi_datafactory_get_factory_git_hub_access_token_args_doc}
/// Arguments for getFactoryGitHubAccessToken.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_factory_git_hub_access_token_args_doc}
class const GetFactoryGitHubAccessTokenArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// GitHub access code.
  required final pulumi.Input<String> gitHubAccessCode,

  /// GitHub access token base URL.
  required final pulumi.Input<String> gitHubAccessTokenBaseUrl,

  /// GitHub application client ID.
  final pulumi.Input<String?>? gitHubClientId,

  /// GitHub bring your own app client secret information.
  final pulumi.Input<GitHubClientSecret?>? gitHubClientSecret,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'gitHubAccessCode': gitHubAccessCode,
      'gitHubAccessTokenBaseUrl': gitHubAccessTokenBaseUrl,
      'gitHubClientId': ?gitHubClientId,
      'gitHubClientSecret':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubClientSecret,
            Map<String, dynamic>
          >(gitHubClientSecret, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      gitHubAccessCode: pulumi.decodeInput(
        map['gitHubAccessCode'],
        pulumi.decodeString,
      ),
      gitHubAccessTokenBaseUrl: pulumi.decodeInput(
        map['gitHubAccessTokenBaseUrl'],
        pulumi.decodeString,
      ),
      gitHubClientId: pulumi.decodeOptionalInput(
        map['gitHubClientId'],
        pulumi.decodeString,
      ),
      gitHubClientSecret: pulumi.decodeOptionalObjectInput(
        map['gitHubClientSecret'],
        GitHubClientSecret.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
