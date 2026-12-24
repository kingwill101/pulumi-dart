// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_repo_source_context_response.dart';
import 'gerrit_source_context_response.dart';
import 'git_source_context_response.dart';

/// A SourceContext is a reference to a tree of files. A SourceContext together with a path point to a unique revision of a single file or directory.
class const SourceContextResponse({
  /// A SourceContext referring to a revision in a Google Cloud Source Repo.
  required final pulumi.Input<CloudRepoSourceContextResponse> cloudRepo,

  /// A SourceContext referring to a Gerrit project.
  required final pulumi.Input<GerritSourceContextResponse> gerrit,

  /// A SourceContext referring to any third party Git repo (e.g., GitHub).
  required final pulumi.Input<GitSourceContextResponse> git,

  /// Labels with user defined metadata.
  required final pulumi.Input<Map<String, String>> labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRepo':
          pulumi.Input.mapInputValue<
            CloudRepoSourceContextResponse,
            Map<String, dynamic>
          >(cloudRepo, (value) => value.toMap()),
      'gerrit':
          pulumi.Input.mapInputValue<
            GerritSourceContextResponse,
            Map<String, dynamic>
          >(gerrit, (value) => value.toMap()),
      'git':
          pulumi.Input.mapInputValue<
            GitSourceContextResponse,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'labels': labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRepo: pulumi.decodeObjectInput(
        map['cloudRepo'],
        CloudRepoSourceContextResponse.fromMap,
      ),
      gerrit: pulumi.decodeObjectInput(
        map['gerrit'],
        GerritSourceContextResponse.fromMap,
      ),
      git: pulumi.decodeObjectInput(
        map['git'],
        GitSourceContextResponse.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
