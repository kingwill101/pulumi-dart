// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomTargetTypeCustomActionsIncludeSkaffoldModuleGit({
  /// Relative path from the repository root to the Skaffold file.
  final pulumi.Input<String?>? path,

  /// Git ref the package should be cloned from.
  final pulumi.Input<String?>? ref,

  /// Git repository the package should be cloned from.
  required final pulumi.Input<String> repo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path, 'ref': ?ref, 'repo': repo};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      repo: pulumi.decodeInput(map['repo'], pulumi.decodeString),
    );
  }
}
