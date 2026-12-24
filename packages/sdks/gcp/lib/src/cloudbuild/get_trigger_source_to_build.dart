// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTriggerSourceToBuild({
  /// The full resource name of the bitbucket server config.
  /// Format: projects/{project}/locations/{location}/bitbucketServerConfigs/{id}.
  required final pulumi.Input<String> bitbucketServerConfig,

  /// The full resource name of the github enterprise config.
  /// Format: projects/{project}/locations/{location}/githubEnterpriseConfigs/{id}. projects/{project}/githubEnterpriseConfigs/{id}.
  required final pulumi.Input<String> githubEnterpriseConfig,

  /// The branch or tag to use. Must start with "refs/" (required).
  required final pulumi.Input<String> ref,

  /// The type of the repo, since it may not be explicit from the repo field (e.g from a URL).
  /// Values can be UNKNOWN, CLOUD_SOURCE_REPOSITORIES, GITHUB, BITBUCKET_SERVER Possible values: ["UNKNOWN", "CLOUD_SOURCE_REPOSITORIES", "GITHUB", "BITBUCKET_SERVER"]
  required final pulumi.Input<String> repoType,

  /// The qualified resource name of the Repo API repository.
  /// Either uri or repository can be specified and is required.
  required final pulumi.Input<String> repository,

  /// The URI of the repo.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitbucketServerConfig': bitbucketServerConfig,
      'githubEnterpriseConfig': githubEnterpriseConfig,
      'ref': ref,
      'repoType': repoType,
      'repository': repository,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitbucketServerConfig: pulumi.decodeInput(
        map['bitbucketServerConfig'],
        pulumi.decodeString,
      ),
      githubEnterpriseConfig: pulumi.decodeInput(
        map['githubEnterpriseConfig'],
        pulumi.decodeString,
      ),
      ref: pulumi.decodeInput(map['ref'], pulumi.decodeString),
      repoType: pulumi.decodeInput(map['repoType'], pulumi.decodeString),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
