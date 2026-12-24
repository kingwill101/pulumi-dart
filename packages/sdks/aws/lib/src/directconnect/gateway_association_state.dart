// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GatewayAssociation resources.
class const GatewayAssociationState({
  /// VPC prefixes (CIDRs) to advertise to the Direct Connect gateway. Defaults to the CIDR block of the VPC associated with the Virtual Gateway. To enable drift detection, must be configured.
  ///
  /// &gt; **NOTE:** `dxGatewayId` and `associatedGatewayId` must be specified for single account Direct Connect gateway associations.
  ///
  /// &gt; **NOTE:** If the `associatedGatewayId` is in another region, an alias in a new provider block for that region should be specified.
  final pulumi.Input<List<String>?>? allowedPrefixes,

  /// The ID of the VGW or transit gateway with which to associate the Direct Connect gateway.
  /// Used for single account Direct Connect gateway associations.
  final pulumi.Input<String?>? associatedGatewayId,

  /// The ID of the AWS account that owns the VGW or transit gateway with which to associate the Direct Connect gateway.
  /// Used for cross-account Direct Connect gateway associations.
  final pulumi.Input<String?>? associatedGatewayOwnerAccountId,

  /// The type of the associated gateway, `transitGateway` or `virtualPrivateGateway`.
  final pulumi.Input<String?>? associatedGatewayType,

  /// The ID of the Direct Connect gateway association.
  final pulumi.Input<String?>? dxGatewayAssociationId,

  /// The ID of the Direct Connect gateway.
  final pulumi.Input<String?>? dxGatewayId,

  /// The ID of the AWS account that owns the Direct Connect gateway.
  final pulumi.Input<String?>? dxGatewayOwnerAccountId,

  /// The ID of the Direct Connect gateway association proposal.
  /// Used for cross-account Direct Connect gateway associations.
  final pulumi.Input<String?>? proposalId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the Transit Gateway Attachment when the type is `transitGateway`.
  final pulumi.Input<String?>? transitGatewayAttachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedPrefixes': ?allowedPrefixes,
      'associatedGatewayId': ?associatedGatewayId,
      'associatedGatewayOwnerAccountId': ?associatedGatewayOwnerAccountId,
      'associatedGatewayType': ?associatedGatewayType,
      'dxGatewayAssociationId': ?dxGatewayAssociationId,
      'dxGatewayId': ?dxGatewayId,
      'dxGatewayOwnerAccountId': ?dxGatewayOwnerAccountId,
      'proposalId': ?proposalId,
      'region': ?region,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedPrefixes: pulumi.decodeOptionalInput(
        map['allowedPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      associatedGatewayId: pulumi.decodeOptionalInput(
        map['associatedGatewayId'],
        pulumi.decodeString,
      ),
      associatedGatewayOwnerAccountId: pulumi.decodeOptionalInput(
        map['associatedGatewayOwnerAccountId'],
        pulumi.decodeString,
      ),
      associatedGatewayType: pulumi.decodeOptionalInput(
        map['associatedGatewayType'],
        pulumi.decodeString,
      ),
      dxGatewayAssociationId: pulumi.decodeOptionalInput(
        map['dxGatewayAssociationId'],
        pulumi.decodeString,
      ),
      dxGatewayId: pulumi.decodeOptionalInput(
        map['dxGatewayId'],
        pulumi.decodeString,
      ),
      dxGatewayOwnerAccountId: pulumi.decodeOptionalInput(
        map['dxGatewayOwnerAccountId'],
        pulumi.decodeString,
      ),
      proposalId: pulumi.decodeOptionalInput(
        map['proposalId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
