// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LocalGatewayRouteTableVirtualInterfaceGroupAssociation resources.
class const LocalGatewayRouteTableVirtualInterfaceGroupAssociationState({
  /// Identifier of the EC2 Local Gateway.
  final pulumi.Input<String?>? localGatewayId,

  /// ARN of the EC2 Local Gateway Route Table.
  final pulumi.Input<String?>? localGatewayRouteTableArn,

  /// Identifier of EC2 Local Gateway Route Table.
  final pulumi.Input<String?>? localGatewayRouteTableId,

  /// Identifier of EC2 Local Gateway Virtual Interface Group.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? localGatewayVirtualInterfaceGroupId,

  /// Identifier of the AWS account that owns the EC2 Local Gateway Virtual Interface Group Association.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the EC2 Local Gateway Route Table Virtual Interface Group Association.
  final pulumi.Input<String?>? state,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localGatewayId': ?localGatewayId,
      'localGatewayRouteTableArn': ?localGatewayRouteTableArn,
      'localGatewayRouteTableId': ?localGatewayRouteTableId,
      'localGatewayVirtualInterfaceGroupId':
          ?localGatewayVirtualInterfaceGroupId,
      'ownerId': ?ownerId,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localGatewayId: pulumi.decodeOptionalInput(
        map['localGatewayId'],
        pulumi.decodeString,
      ),
      localGatewayRouteTableArn: pulumi.decodeOptionalInput(
        map['localGatewayRouteTableArn'],
        pulumi.decodeString,
      ),
      localGatewayRouteTableId: pulumi.decodeOptionalInput(
        map['localGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      localGatewayVirtualInterfaceGroupId: pulumi.decodeOptionalInput(
        map['localGatewayVirtualInterfaceGroupId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
