// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'drt_access_role_arn_association_timeouts.dart';

/// {@template pulumi_shield_drt_access_role_arn_association_drt_access_role_arn_association_args_doc}
/// The set of arguments for DrtAccessRoleArnAssociation.
/// {@endtemplate}
/// {@macro pulumi_shield_drt_access_role_arn_association_drt_access_role_arn_association_args_doc}
class const DrtAccessRoleArnAssociationArgs({
  /// ARN of the role the SRT will use to access your AWS account. Prior to making the AssociateDRTRole request, you must attach the `AWSShieldDRTAccessPolicy` managed policy to this role.
  required final pulumi.Input<String> roleArn,
  final pulumi.Input<DrtAccessRoleArnAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleArn': roleArn,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DrtAccessRoleArnAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DrtAccessRoleArnAssociationTimeouts.fromMap,
      ),
    );
  }
}
