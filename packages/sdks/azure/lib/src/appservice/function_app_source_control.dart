// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionAppSourceControl({
  /// The branch of the remote repository to use. Defaults to 'master'.
  final pulumi.Input<String?>? branch,

  /// Limits to manual integration. Defaults to `false` if not specified.
  final pulumi.Input<bool?>? manualIntegration,

  /// The URL of the source code repository.
  final pulumi.Input<String?>? repoUrl,

  /// Enable roll-back for the repository. Defaults to `false` if not specified.
  final pulumi.Input<bool?>? rollbackEnabled,

  /// Use Mercurial if `true`, otherwise uses Git.
  final pulumi.Input<bool?>? useMercurial,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'manualIntegration': ?manualIntegration,
      'repoUrl': ?repoUrl,
      'rollbackEnabled': ?rollbackEnabled,
      'useMercurial': ?useMercurial,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      manualIntegration: pulumi.decodeOptionalInput(
        map['manualIntegration'],
        pulumi.decodeBool,
      ),
      repoUrl: pulumi.decodeOptionalInput(map['repoUrl'], pulumi.decodeString),
      rollbackEnabled: pulumi.decodeOptionalInput(
        map['rollbackEnabled'],
        pulumi.decodeBool,
      ),
      useMercurial: pulumi.decodeOptionalInput(
        map['useMercurial'],
        pulumi.decodeBool,
      ),
    );
  }
}
