// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_policy_association_access_scope.dart';

/// {@template pulumi_eks_access_policy_association_access_policy_association_args_doc}
/// The set of arguments for AccessPolicyAssociation.
/// {@endtemplate}
/// {@macro pulumi_eks_access_policy_association_access_policy_association_args_doc}
class const AccessPolicyAssociationArgs({
  /// The configuration block to determine the scope of the access. See `accessScope` Block below.
  required final pulumi.Input<AccessPolicyAssociationAccessScope> accessScope,

  /// Name of the EKS Cluster.
  required final pulumi.Input<String> clusterName,

  /// The ARN of the access policy that you're associating.
  required final pulumi.Input<String> policyArn,

  /// The IAM Principal ARN which requires Authentication access to the EKS cluster.
  required final pulumi.Input<String> principalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessScope':
          pulumi.Input.mapInputValue<
            AccessPolicyAssociationAccessScope,
            Map<String, dynamic>
          >(accessScope, (value) => value.toMap()),
      'clusterName': clusterName,
      'policyArn': policyArn,
      'principalArn': principalArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessScope: pulumi.decodeObjectInput(
        map['accessScope'],
        AccessPolicyAssociationAccessScope.fromMap,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      policyArn: pulumi.decodeInput(map['policyArn'], pulumi.decodeString),
      principalArn: pulumi.decodeInput(
        map['principalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
