// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointTransitGatewayConfiguration({
  /// List of availability zone IDs in which the transit gateway is present. Conflicts with `availabilityZones`.
  final pulumi.Input<List<String>?>? availabilityZoneIds,

  /// List of availability zones in which the transit gateway is present. Conflicts with `availabilityZoneIds`.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// ID of the Transit Gateway attachment.
  final pulumi.Input<String?>? transitGatewayAttachmentId,

  /// ID of the Transit Gateway to which the Client VPN endpoint is associated.
  final pulumi.Input<String?>? transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneIds': ?availabilityZoneIds,
      'availabilityZones': ?availabilityZones,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayId': ?transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneIds: pulumi.decodeOptionalInput(
        map['availabilityZoneIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
