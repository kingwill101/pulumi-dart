// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mirror_config.dart';

/// {@template pulumi_sourcerepo_v1_repo_args_doc}
/// The set of arguments for Repo.
/// {@endtemplate}
/// {@macro pulumi_sourcerepo_v1_repo_args_doc}
class const RepoArgs({
  /// How this repository mirrors a repository managed by another service. Read-only field.
  final pulumi.Input<MirrorConfig?>? mirrorConfig,

  /// Resource name of the repository, of the form `projects//repos/`. The repo name may contain slashes. eg, `projects/myproject/repos/name/with/slash`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// How this repository publishes a change in the repository through Cloud Pub/Sub. Keyed by the topic names.
  final pulumi.Input<Map<String, String>?>? pubsubConfigs,

  /// The disk usage of the repo, in bytes. Read-only field. Size is only returned by GetRepo.
  final pulumi.Input<String?>? size,

  /// URL to clone the repository from Google Cloud Source Repositories. Read-only field.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mirrorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MirrorConfig,
            Map<String, dynamic>
          >(mirrorConfig, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'pubsubConfigs': ?pubsubConfigs,
      'size': ?size,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mirrorConfig: pulumi.decodeOptionalObjectInput(
        map['mirrorConfig'],
        MirrorConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pubsubConfigs: pulumi.decodeOptionalInput(
        map['pubsubConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
