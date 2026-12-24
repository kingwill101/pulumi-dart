// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_repo_source_context.dart';
import 'gerrit_source_context.dart';
import 'git_source_context.dart';

/// A SourceContext is a reference to a tree of files. A SourceContext together with a path point to a unique revision of a single file or directory.
class const SourceContext({
  /// A SourceContext referring to a revision in a Google Cloud Source Repo.
  final pulumi.Input<CloudRepoSourceContext?>? cloudRepo,

  /// A SourceContext referring to a Gerrit project.
  final pulumi.Input<GerritSourceContext?>? gerrit,

  /// A SourceContext referring to any third party Git repo (e.g., GitHub).
  final pulumi.Input<GitSourceContext?>? git,

  /// Labels with user defined metadata.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRepo':
          ?pulumi.Input.mapOptionalInputValue<
            CloudRepoSourceContext,
            Map<String, dynamic>
          >(cloudRepo, (value) => value.toMap()),
      'gerrit':
          ?pulumi.Input.mapOptionalInputValue<
            GerritSourceContext,
            Map<String, dynamic>
          >(gerrit, (value) => value.toMap()),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            GitSourceContext,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRepo: pulumi.decodeOptionalObjectInput(
        map['cloudRepo'],
        CloudRepoSourceContext.fromMap,
      ),
      gerrit: pulumi.decodeOptionalObjectInput(
        map['gerrit'],
        GerritSourceContext.fromMap,
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        GitSourceContext.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
