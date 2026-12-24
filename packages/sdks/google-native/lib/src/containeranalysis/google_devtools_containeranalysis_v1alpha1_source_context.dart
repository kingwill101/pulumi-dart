// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_cloud_repo_source_context.dart';
import 'google_devtools_containeranalysis_v1alpha1_gerrit_source_context.dart';
import 'google_devtools_containeranalysis_v1alpha1_git_source_context.dart';

/// A SourceContext is a reference to a tree of files. A SourceContext together with a path point to a unique revision of a single file or directory.
class const GoogleDevtoolsContaineranalysisV1alpha1SourceContext({
  /// A SourceContext referring to a revision in a Google Cloud Source Repo.
  final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1CloudRepoSourceContext?
  >?
  cloudRepo,

  /// A SourceContext referring to a Gerrit project.
  final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1GerritSourceContext?
  >?
  gerrit,

  /// A SourceContext referring to any third party Git repo (e.g., GitHub).
  final pulumi.Input<GoogleDevtoolsContaineranalysisV1alpha1GitSourceContext?>?
  git,

  /// Labels with user defined metadata.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRepo':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1CloudRepoSourceContext,
            Map<String, dynamic>
          >(cloudRepo, (value) => value.toMap()),
      'gerrit':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1GerritSourceContext,
            Map<String, dynamic>
          >(gerrit, (value) => value.toMap()),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1GitSourceContext,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRepo: pulumi.decodeOptionalObjectInput(
        map['cloudRepo'],
        GoogleDevtoolsContaineranalysisV1alpha1CloudRepoSourceContext.fromMap,
      ),
      gerrit: pulumi.decodeOptionalObjectInput(
        map['gerrit'],
        GoogleDevtoolsContaineranalysisV1alpha1GerritSourceContext.fromMap,
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        GoogleDevtoolsContaineranalysisV1alpha1GitSourceContext.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
