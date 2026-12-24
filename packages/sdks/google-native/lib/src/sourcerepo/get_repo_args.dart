// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sourcerepo_v1_get_repo_args_doc}
/// Arguments for getRepo.
/// {@endtemplate}
/// {@macro pulumi_sourcerepo_v1_get_repo_args_doc}
class const GetRepoArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> repoId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'repoId': repoId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repoId: pulumi.decodeInput(map['repoId'], pulumi.decodeString),
    );
  }
}
