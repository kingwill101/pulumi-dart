// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NatGatewayAvailabilityZoneAddress({
  /// List of allocation IDs of the Elastic IP addresses (EIPs) to be used for handling outbound NAT traffic in this specific Availability Zone.
  final pulumi.Input<List<String>?>? allocationIds,

  /// Availability Zone (e.g. `us-west-2a`) where this specific NAT gateway configuration will be active. Exactly one of `availabilityZone` or `availabilityZoneId` must be specified.
  final pulumi.Input<String?>? availabilityZone,

  /// Availability Zone ID (e.g. `usw2-az2`) where this specific NAT gateway configuration will be active. Exactly one of `availabilityZone` or `availabilityZoneId` must be specified.
  final pulumi.Input<String?>? availabilityZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationIds': ?allocationIds,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationIds: pulumi.decodeOptionalInput(
        map['allocationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
