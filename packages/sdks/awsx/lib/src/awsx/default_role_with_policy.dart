// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_with_policy.dart';

/// Role and policy attachments with default setup unless explicitly skipped or an existing role ARN provided.
class const DefaultRoleWithPolicy({
  /// Args to use when creating the role and policies. Can't be specified if `roleArn` is used.
  final pulumi.Input<RoleWithPolicy?>? args,

  /// ARN of existing role to use instead of creating a new role. Cannot be used in combination with `args` or `opts`.
  final pulumi.Input<String?>? roleArn,

  /// Skips creation of the role if set to `true`.
  final pulumi.Input<bool?>? skip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args':
          ?pulumi.Input.mapOptionalInputValue<
            RoleWithPolicy,
            Map<String, dynamic>
          >(args, (value) => value.toMap()),
      'roleArn': ?roleArn,
      'skip': ?skip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalObjectInput(
        map['args'],
        RoleWithPolicy.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeBool),
    );
  }
}
