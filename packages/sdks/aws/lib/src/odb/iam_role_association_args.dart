// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iam_role_association_timeouts.dart';

/// {@template pulumi_odb_iam_role_association_iam_role_association_args_doc}
/// The set of arguments for IamRoleAssociation.
/// {@endtemplate}
/// {@macro pulumi_odb_iam_role_association_iam_role_association_args_doc}
class const IamRoleAssociationArgs({
  /// AWS integration configuration for the IAM role association. Valid value: `KmsTde`.
  required final pulumi.Input<String> awsIntegration,

  /// IAM role ARN to associate.
  required final pulumi.Input<String> iamRoleArn,

  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Oracle Database@AWS resource ARN to associate the IAM role with.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> resourceArn,
  final pulumi.Input<IamRoleAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsIntegration': awsIntegration,
      'iamRoleArn': iamRoleArn,
      'region': ?region,
      'resourceArn': resourceArn,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            IamRoleAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsIntegration: pulumi.decodeInput(
        map['awsIntegration'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        IamRoleAssociationTimeouts.fromMap,
      ),
    );
  }
}
