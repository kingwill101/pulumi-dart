// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_group.dart';

/// Security Group with default setup unless explicitly skipped or an existing security group id provided.
class const DefaultSecurityGroup({
  /// Args to use when creating the security group. Can't be specified if `securityGroupId` is used.
  final pulumi.Input<SecurityGroup?>? args,

  /// Id of existing security group to use instead of creating a new security group. Cannot be used in combination with `args` or `opts`.
  final pulumi.Input<String?>? securityGroupId,

  /// Skips creation of the security group if set to `true`.
  final pulumi.Input<bool?>? skip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGroup,
            Map<String, dynamic>
          >(args, (value) => value.toMap()),
      'securityGroupId': ?securityGroupId,
      'skip': ?skip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalObjectInput(
        map['args'],
        SecurityGroup.fromMap,
      ),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeBool),
    );
  }
}
