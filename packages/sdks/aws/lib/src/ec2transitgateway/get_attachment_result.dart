// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_attachment_filter.dart';

/// Result data returned by getAttachment.
class const GetAttachmentResult({
  /// ARN of the attachment.
  final String? arn,

  /// The state of the association (see [the underlying AWS API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_TransitGatewayAttachmentAssociation.html) for valid values).
  final String? associationState,

  /// The ID of the route table for the transit gateway.
  final String? associationTransitGatewayRouteTableId,
  final List<GetAttachmentFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// ID of the resource.
  final String? resourceId,

  /// ID of the AWS account that owns the resource.
  final String? resourceOwnerId,

  /// Resource type.
  final String? resourceType,

  /// Attachment state.
  final String? state,

  /// Key-value tags for the attachment.
  final Map<String, String>? tags,
  final String? transitGatewayAttachmentId,

  /// ID of the transit gateway.
  final String? transitGatewayId,

  /// The ID of the AWS account that owns the transit gateway.
  final String? transitGatewayOwnerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associationState': ?associationState,
      'associationTransitGatewayRouteTableId':
          ?associationTransitGatewayRouteTableId,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAttachmentFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'region': ?region,
      'resourceId': ?resourceId,
      'resourceOwnerId': ?resourceOwnerId,
      'resourceType': ?resourceType,
      'state': ?state,
      'tags': ?tags,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayId': ?transitGatewayId,
      'transitGatewayOwnerId': ?transitGatewayOwnerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associationState: pulumi.decodeOptional(
        map['associationState'],
        pulumi.decodeString,
      ),
      associationTransitGatewayRouteTableId: pulumi.decodeOptional(
        map['associationTransitGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetAttachmentFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      resourceOwnerId: pulumi.decodeOptional(
        map['resourceOwnerId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayAttachmentId: pulumi.decodeOptional(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transitGatewayOwnerId: pulumi.decodeOptional(
        map['transitGatewayOwnerId'],
        pulumi.decodeString,
      ),
    );
  }
}
