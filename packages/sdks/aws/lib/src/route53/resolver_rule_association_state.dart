// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResolverRuleAssociation resources.
class const ResolverRuleAssociationState({
  /// A name for the association that you're creating between a resolver rule and a VPC.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the resolver rule that you want to associate with the VPC.
  final pulumi.Input<String?>? resolverRuleId,

  /// The ID of the VPC that you want to associate the resolver rule with.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'resolverRuleId': ?resolverRuleId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resolverRuleId: pulumi.decodeOptionalInput(
        map['resolverRuleId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
