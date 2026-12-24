// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WebAclAssociation resources.
class const WebAclAssociationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource to associate with. For example, an Application Load Balancer or API Gateway Stage.
  final pulumi.Input<String?>? resourceArn,

  /// ID of the WAF Regional WebACL to create an association.
  final pulumi.Input<String?>? webAclId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceArn': ?resourceArn,
      'webAclId': ?webAclId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      webAclId: pulumi.decodeOptionalInput(
        map['webAclId'],
        pulumi.decodeString,
      ),
    );
  }
}
