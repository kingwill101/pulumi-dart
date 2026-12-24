// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointTransitGatewayConfiguration({
  required final pulumi.Input<List<String>> availabilityZoneIds,
  required final pulumi.Input<List<String>> availabilityZones,
  required final pulumi.Input<String> transitGatewayAttachmentId,
  required final pulumi.Input<String> transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneIds': availabilityZoneIds,
      'availabilityZones': availabilityZones,
      'transitGatewayAttachmentId': transitGatewayAttachmentId,
      'transitGatewayId': transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneIds: pulumi.decodeInput(
        map['availabilityZoneIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityZones: pulumi.decodeInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transitGatewayAttachmentId: pulumi.decodeInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
