// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbuild_v1_get_git_lab_config_args_doc}
/// Arguments for getGitLabConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v1_get_git_lab_config_args_doc}
class const GetGitLabConfigArgs({
  required final pulumi.Input<String> gitLabConfigId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitLabConfigId': gitLabConfigId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitLabConfigId: pulumi.decodeInput(
        map['gitLabConfigId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
