// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iam_policy_assignment_identities.dart';

/// {@template pulumi_quicksight_iam_policy_assignment_iam_policy_assignment_args_doc}
/// The set of arguments for IamPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_quicksight_iam_policy_assignment_iam_policy_assignment_args_doc}
class const IamPolicyAssignmentArgs({
  /// Name of the assignment.
  required final pulumi.Input<String> assignmentName,

  /// Status of the assignment. Valid values are `ENABLED`, `DISABLED`, and `DRAFT`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> assignmentStatus,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Amazon QuickSight users, groups, or both to assign the policy to. See `identities` block.
  final pulumi.Input<IamPolicyAssignmentIdentities?>? identities,

  /// Namespace that contains the assignment. Defaults to `default`.
  final pulumi.Input<String?>? namespace,

  /// ARN of the IAM policy to apply to the Amazon QuickSight users and groups specified in this assignment.
  final pulumi.Input<String?>? policyArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentName': assignmentName,
      'assignmentStatus': assignmentStatus,
      'awsAccountId': ?awsAccountId,
      'identities':
          ?pulumi.Input.mapOptionalInputValue<
            IamPolicyAssignmentIdentities,
            Map<String, dynamic>
          >(identities, (value) => value.toMap()),
      'namespace': ?namespace,
      'policyArn': ?policyArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentName: pulumi.decodeInput(
        map['assignmentName'],
        pulumi.decodeString,
      ),
      assignmentStatus: pulumi.decodeInput(
        map['assignmentStatus'],
        pulumi.decodeString,
      ),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      identities: pulumi.decodeOptionalObjectInput(
        map['identities'],
        IamPolicyAssignmentIdentities.fromMap,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      policyArn: pulumi.decodeOptionalInput(
        map['policyArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
