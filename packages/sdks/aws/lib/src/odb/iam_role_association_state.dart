// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iam_role_association_timeouts.dart';

/// Input properties used for looking up and filtering IamRoleAssociation resources.
class const IamRoleAssociationState({
  /// AWS integration configuration for the IAM role association. Valid value: `KmsTde`.
  final pulumi.Input<String?>? awsIntegration,

  /// IAM role ARN to associate.
  final pulumi.Input<String?>? iamRoleArn,

  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Oracle Database@AWS resource ARN to associate the IAM role with.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? resourceArn,

  /// Current IAM role association status.
  final pulumi.Input<String?>? status,

  /// Additional details about the current status, when available.
  final pulumi.Input<String?>? statusReason,
  final pulumi.Input<IamRoleAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsIntegration': ?awsIntegration,
      'iamRoleArn': ?iamRoleArn,
      'region': ?region,
      'resourceArn': ?resourceArn,
      'status': ?status,
      'statusReason': ?statusReason,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            IamRoleAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsIntegration: pulumi.decodeOptionalInput(
        map['awsIntegration'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        IamRoleAssociationTimeouts.fromMap,
      ),
    );
  }
}
