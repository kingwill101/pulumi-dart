// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The source reference for the GitRepository object.
class const RepositoryRefDefinitionResponse({
  /// The git repository branch name to checkout.
  final pulumi.Input<String?>? branch,

  /// The commit SHA to checkout. This value must be combined with the branch name to be valid. This takes precedence over semver.
  final pulumi.Input<String?>? commit,

  /// The semver range used to match against git repository tags. This takes precedence over tag.
  final pulumi.Input<String?>? semver,

  /// The git repository tag name to checkout. This takes precedence over branch.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'commit': ?commit,
      'semver': ?semver,
      'tag': ?tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      commit: pulumi.decodeOptionalInput(map['commit'], pulumi.decodeString),
      semver: pulumi.decodeOptionalInput(map['semver'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
