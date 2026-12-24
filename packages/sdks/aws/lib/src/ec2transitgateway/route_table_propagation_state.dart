// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RouteTablePropagation resources.
class const RouteTablePropagationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the resource
  final pulumi.Input<String?>? resourceId,

  /// Type of the resource
  final pulumi.Input<String?>? resourceType,

  /// Identifier of EC2 Transit Gateway Attachment.
  final pulumi.Input<String?>? transitGatewayAttachmentId,

  /// Identifier of EC2 Transit Gateway Route Table.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? transitGatewayRouteTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayRouteTableId': ?transitGatewayRouteTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayRouteTableId: pulumi.decodeOptionalInput(
        map['transitGatewayRouteTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
