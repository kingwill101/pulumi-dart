// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionAppSourceControl({
  /// The branch of the remote repository in use.
  required final pulumi.Input<String> branch,

  /// Limits to manual integration.
  required final pulumi.Input<bool> manualIntegration,

  /// The URL of the source code repository.
  required final pulumi.Input<String> repoUrl,

  /// Is roll-back enabled for the repository.
  required final pulumi.Input<bool> rollbackEnabled,

  /// Uses Mercurial if `true`, otherwise uses Git.
  required final pulumi.Input<bool> useMercurial,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': branch,
      'manualIntegration': manualIntegration,
      'repoUrl': repoUrl,
      'rollbackEnabled': rollbackEnabled,
      'useMercurial': useMercurial,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeInput(map['branch'], pulumi.decodeString),
      manualIntegration: pulumi.decodeInput(
        map['manualIntegration'],
        pulumi.decodeBool,
      ),
      repoUrl: pulumi.decodeInput(map['repoUrl'], pulumi.decodeString),
      rollbackEnabled: pulumi.decodeInput(
        map['rollbackEnabled'],
        pulumi.decodeBool,
      ),
      useMercurial: pulumi.decodeInput(map['useMercurial'], pulumi.decodeBool),
    );
  }
}
