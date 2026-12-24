import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/eks.dart' as pulumi_aws_eks;

/// Associates an access policy and its scope to an IAM principal.
///
/// See for more details:
/// https://docs.aws.amazon.com/eks/latest/userguide/access-entries.html
class const AccessPolicyAssociation({
  /// The scope of the access policy association. This controls whether the access policy is scoped to the cluster or to a particular namespace.
  required final pulumi.Input<pulumi_aws_eks.AccessPolicyAssociationAccessScope>
  accessScope,

  /// The ARN of the access policy to associate with the principal
  required final pulumi.Input<String> policyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessScope':
          pulumi.Input.mapInputValue<
            pulumi_aws_eks.AccessPolicyAssociationAccessScope,
            Map<String, dynamic>
          >(accessScope, (value) => value.toMap()),
      'policyArn': policyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessScope: pulumi.decodeObjectInput(
        map['accessScope'],
        pulumi_aws_eks.AccessPolicyAssociationAccessScope.fromMap,
      ),
      policyArn: pulumi.decodeInput(map['policyArn'], pulumi.decodeString),
    );
  }
}
