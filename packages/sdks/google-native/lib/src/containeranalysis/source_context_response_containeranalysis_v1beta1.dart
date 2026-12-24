// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_repo_source_context_response_containeranalysis_v1beta1.dart';
import 'gerrit_source_context_response_containeranalysis_v1beta1.dart';
import 'git_source_context_response_containeranalysis_v1beta1.dart';

/// A SourceContext is a reference to a tree of files. A SourceContext together with a path point to a unique revision of a single file or directory.
class const SourceContextResponseContaineranalysisV1beta1({
  /// A SourceContext referring to a revision in a Google Cloud Source Repo.
  required final pulumi.Input<
    CloudRepoSourceContextResponseContaineranalysisV1beta1
  >
  cloudRepo,

  /// A SourceContext referring to a Gerrit project.
  required final pulumi.Input<
    GerritSourceContextResponseContaineranalysisV1beta1
  >
  gerrit,

  /// A SourceContext referring to any third party Git repo (e.g., GitHub).
  required final pulumi.Input<GitSourceContextResponseContaineranalysisV1beta1>
  git,

  /// Labels with user defined metadata.
  required final pulumi.Input<Map<String, String>> labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRepo':
          pulumi.Input.mapInputValue<
            CloudRepoSourceContextResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(cloudRepo, (value) => value.toMap()),
      'gerrit':
          pulumi.Input.mapInputValue<
            GerritSourceContextResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(gerrit, (value) => value.toMap()),
      'git':
          pulumi.Input.mapInputValue<
            GitSourceContextResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'labels': labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRepo: pulumi.decodeObjectInput(
        map['cloudRepo'],
        CloudRepoSourceContextResponseContaineranalysisV1beta1.fromMap,
      ),
      gerrit: pulumi.decodeObjectInput(
        map['gerrit'],
        GerritSourceContextResponseContaineranalysisV1beta1.fromMap,
      ),
      git: pulumi.decodeObjectInput(
        map['git'],
        GitSourceContextResponseContaineranalysisV1beta1.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
