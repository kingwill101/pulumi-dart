// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentTerraformBlueprintGitSource({
  /// Subdirectory within the repo.
  final pulumi.Input<String?>? directory,

  /// Git reference (branch or tag).
  final pulumi.Input<String?>? ref,

  /// Repository URL.
  required final pulumi.Input<String> repo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directory': ?directory,
      'ref': ?ref,
      'repo': repo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directory: pulumi.decodeOptionalInput(
        map['directory'],
        pulumi.decodeString,
      ),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      repo: pulumi.decodeInput(map['repo'], pulumi.decodeString),
    );
  }
}
