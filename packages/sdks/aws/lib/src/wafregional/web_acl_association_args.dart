// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_wafregional_web_acl_association_web_acl_association_args_doc}
/// The set of arguments for WebAclAssociation.
/// {@endtemplate}
/// {@macro pulumi_wafregional_web_acl_association_web_acl_association_args_doc}
class const WebAclAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource to associate with. For example, an Application Load Balancer or API Gateway Stage.
  required final pulumi.Input<String> resourceArn,

  /// ID of the WAF Regional WebACL to create an association.
  required final pulumi.Input<String> webAclId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceArn': resourceArn,
      'webAclId': webAclId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      webAclId: pulumi.decodeInput(map['webAclId'], pulumi.decodeString),
    );
  }
}
