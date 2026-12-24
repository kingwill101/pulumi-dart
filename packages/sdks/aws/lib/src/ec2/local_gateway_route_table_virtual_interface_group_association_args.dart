// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_local_gateway_route_table_virtual_interface_group_association_local_gateway_route_table_virtual_interface_group_association_args_doc}
/// The set of arguments for LocalGatewayRouteTableVirtualInterfaceGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2_local_gateway_route_table_virtual_interface_group_association_local_gateway_route_table_virtual_interface_group_association_args_doc}
class const LocalGatewayRouteTableVirtualInterfaceGroupAssociationArgs({
  /// Identifier of EC2 Local Gateway Route Table.
  required final pulumi.Input<String> localGatewayRouteTableId,

  /// Identifier of EC2 Local Gateway Virtual Interface Group.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> localGatewayVirtualInterfaceGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localGatewayRouteTableId': localGatewayRouteTableId,
      'localGatewayVirtualInterfaceGroupId':
          localGatewayVirtualInterfaceGroupId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localGatewayRouteTableId: pulumi.decodeInput(
        map['localGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      localGatewayVirtualInterfaceGroupId: pulumi.decodeInput(
        map['localGatewayVirtualInterfaceGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
