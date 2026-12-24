// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_policy_association_access_scope.dart';

/// Input properties used for looking up and filtering AccessPolicyAssociation resources.
class const AccessPolicyAssociationState({
  /// The configuration block to determine the scope of the access. See `accessScope` Block below.
  final pulumi.Input<AccessPolicyAssociationAccessScope?>? accessScope,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the policy was associated.
  final pulumi.Input<String?>? associatedAt,

  /// Name of the EKS Cluster.
  final pulumi.Input<String?>? clusterName,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the policy was updated.
  final pulumi.Input<String?>? modifiedAt,

  /// The ARN of the access policy that you're associating.
  final pulumi.Input<String?>? policyArn,

  /// The IAM Principal ARN which requires Authentication access to the EKS cluster.
  final pulumi.Input<String?>? principalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessScope':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyAssociationAccessScope,
            Map<String, dynamic>
          >(accessScope, (value) => value.toMap()),
      'associatedAt': ?associatedAt,
      'clusterName': ?clusterName,
      'modifiedAt': ?modifiedAt,
      'policyArn': ?policyArn,
      'principalArn': ?principalArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessScope: pulumi.decodeOptionalObjectInput(
        map['accessScope'],
        AccessPolicyAssociationAccessScope.fromMap,
      ),
      associatedAt: pulumi.decodeOptionalInput(
        map['associatedAt'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      policyArn: pulumi.decodeOptionalInput(
        map['policyArn'],
        pulumi.decodeString,
      ),
      principalArn: pulumi.decodeOptionalInput(
        map['principalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
