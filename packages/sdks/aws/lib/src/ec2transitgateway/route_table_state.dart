// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RouteTable resources.
class const RouteTableState({
  /// EC2 Transit Gateway Route Table ARN.
  final pulumi.Input<String?>? arn,

  /// Boolean whether this is the default association route table for the EC2 Transit Gateway.
  final pulumi.Input<bool?>? defaultAssociationRouteTable,

  /// Boolean whether this is the default propagation route table for the EC2 Transit Gateway.
  final pulumi.Input<bool?>? defaultPropagationRouteTable,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the EC2 Transit Gateway Route Table. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Identifier of EC2 Transit Gateway.
  final pulumi.Input<String?>? transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultAssociationRouteTable': ?defaultAssociationRouteTable,
      'defaultPropagationRouteTable': ?defaultPropagationRouteTable,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitGatewayId': ?transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      defaultAssociationRouteTable: pulumi.decodeOptionalInput(
        map['defaultAssociationRouteTable'],
        pulumi.decodeBool,
      ),
      defaultPropagationRouteTable: pulumi.decodeOptionalInput(
        map['defaultPropagationRouteTable'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
