// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2transitgateway_policy_table_association_policy_table_association_args_doc}
/// The set of arguments for PolicyTableAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_policy_table_association_policy_table_association_args_doc}
class const PolicyTableAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of EC2 Transit Gateway Attachment.
  required final pulumi.Input<String> transitGatewayAttachmentId,

  /// Identifier of EC2 Transit Gateway Policy Table.
  required final pulumi.Input<String> transitGatewayPolicyTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'transitGatewayAttachmentId': transitGatewayAttachmentId,
      'transitGatewayPolicyTableId': transitGatewayPolicyTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transitGatewayAttachmentId: pulumi.decodeInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayPolicyTableId: pulumi.decodeInput(
        map['transitGatewayPolicyTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
