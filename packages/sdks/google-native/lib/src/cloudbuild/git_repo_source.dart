// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_repo_source_repo_type.dart';

/// GitRepoSource describes a repo and ref of a code repository.
class const GitRepoSource({
  /// The full resource name of the bitbucket server config. Format: `projects/{project}/locations/{location}/bitbucketServerConfigs/{id}`.
  final pulumi.Input<String?>? bitbucketServerConfig,

  /// The full resource name of the github enterprise config. Format: `projects/{project}/locations/{location}/githubEnterpriseConfigs/{id}`. `projects/{project}/githubEnterpriseConfigs/{id}`.
  final pulumi.Input<String?>? githubEnterpriseConfig,

  /// The branch or tag to use. Must start with "refs/" (required).
  final pulumi.Input<String?>? ref,

  /// See RepoType below.
  final pulumi.Input<GitRepoSourceRepoType?>? repoType,

  /// The connected repository resource name, in the format `projects/*/locations/*/connections/*/repositories/*`. Either `uri` or `repository` can be specified and is required.
  final pulumi.Input<String?>? repository,

  /// The URI of the repo (e.g. https://github.com/user/repo.git). Either `uri` or `repository` can be specified and is required.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitbucketServerConfig': ?bitbucketServerConfig,
      'githubEnterpriseConfig': ?githubEnterpriseConfig,
      'ref': ?ref,
      'repoType':
          ?pulumi.Input.mapOptionalInputValue<GitRepoSourceRepoType, String>(
            repoType,
            (value) => value.wireValue,
          ),
      'repository': ?repository,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitbucketServerConfig: pulumi.decodeOptionalInput(
        map['bitbucketServerConfig'],
        pulumi.decodeString,
      ),
      githubEnterpriseConfig: pulumi.decodeOptionalInput(
        map['githubEnterpriseConfig'],
        pulumi.decodeString,
      ),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      repoType: pulumi.decodeEnumOptionalInput(
        map['repoType'],
        GitRepoSourceRepoType.fromValue,
      ),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
