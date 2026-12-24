// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SSH({
  /// Useful for distinguishing different servers that are part of the same
  /// build.
  ///
  /// A value of `default` is appropriate if only dealing with a single host.
  required final pulumi.Input<String> id,

  /// SSH agent socket or private keys to expose to the build under the given
  /// identifier.
  ///
  /// Defaults to `[$SSH_AUTH_SOCK]`.
  ///
  /// Note that your keys are **not** automatically added when using an
  /// agent. Run `ssh-add -l` locally to confirm which public keys are
  /// visible to the agent; these will be exposed to your build.
  final pulumi.Input<List<String>?>? paths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'paths': ?paths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
