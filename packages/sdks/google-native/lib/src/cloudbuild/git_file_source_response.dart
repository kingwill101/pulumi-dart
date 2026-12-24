// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GitFileSource describes a file within a (possibly remote) code repository.
class const GitFileSourceResponse({
  /// The full resource name of the bitbucket server config. Format: `projects/{project}/locations/{location}/bitbucketServerConfigs/{id}`.
  required final pulumi.Input<String> bitbucketServerConfig,

  /// The full resource name of the github enterprise config. Format: `projects/{project}/locations/{location}/githubEnterpriseConfigs/{id}`. `projects/{project}/githubEnterpriseConfigs/{id}`.
  required final pulumi.Input<String> githubEnterpriseConfig,

  /// The path of the file, with the repo root as the root of the path.
  required final pulumi.Input<String> path,

  /// See RepoType above.
  required final pulumi.Input<String> repoType,

  /// The fully qualified resource name of the Repos API repository. Either URI or repository can be specified. If unspecified, the repo from which the trigger invocation originated is assumed to be the repo from which to read the specified path.
  required final pulumi.Input<String> repository,

  /// The branch, tag, arbitrary ref, or SHA version of the repo to use when resolving the filename (optional). This field respects the same syntax/resolution as described here: https://git-scm.com/docs/gitrevisions If unspecified, the revision from which the trigger invocation originated is assumed to be the revision from which to read the specified path.
  required final pulumi.Input<String> revision,

  /// The URI of the repo. Either uri or repository can be specified. If unspecified, the repo from which the trigger invocation originated is assumed to be the repo from which to read the specified path.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitbucketServerConfig': bitbucketServerConfig,
      'githubEnterpriseConfig': githubEnterpriseConfig,
      'path': path,
      'repoType': repoType,
      'repository': repository,
      'revision': revision,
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
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      repoType: pulumi.decodeInput(map['repoType'], pulumi.decodeString),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
