// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_repo_source_context_containeranalysis_v1beta1.dart';
import 'gerrit_source_context_containeranalysis_v1beta1.dart';
import 'git_source_context_containeranalysis_v1beta1.dart';

/// A SourceContext is a reference to a tree of files. A SourceContext together with a path point to a unique revision of a single file or directory.
class const SourceContextContaineranalysisV1beta1({
  /// A SourceContext referring to a revision in a Google Cloud Source Repo.
  final pulumi.Input<CloudRepoSourceContextContaineranalysisV1beta1?>?
  cloudRepo,

  /// A SourceContext referring to a Gerrit project.
  final pulumi.Input<GerritSourceContextContaineranalysisV1beta1?>? gerrit,

  /// A SourceContext referring to any third party Git repo (e.g., GitHub).
  final pulumi.Input<GitSourceContextContaineranalysisV1beta1?>? git,

  /// Labels with user defined metadata.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRepo':
          ?pulumi.Input.mapOptionalInputValue<
            CloudRepoSourceContextContaineranalysisV1beta1,
            Map<String, dynamic>
          >(cloudRepo, (value) => value.toMap()),
      'gerrit':
          ?pulumi.Input.mapOptionalInputValue<
            GerritSourceContextContaineranalysisV1beta1,
            Map<String, dynamic>
          >(gerrit, (value) => value.toMap()),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            GitSourceContextContaineranalysisV1beta1,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRepo: pulumi.decodeOptionalObjectInput(
        map['cloudRepo'],
        CloudRepoSourceContextContaineranalysisV1beta1.fromMap,
      ),
      gerrit: pulumi.decodeOptionalObjectInput(
        map['gerrit'],
        GerritSourceContextContaineranalysisV1beta1.fromMap,
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        GitSourceContextContaineranalysisV1beta1.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
