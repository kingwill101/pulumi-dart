// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNatGatewayAvailabilityZoneAddress({
  /// List of allocation IDs of the Elastic IP addresses (EIPs) to be used for handling outbound NAT traffic in this specific Availability Zone.
  required final pulumi.Input<List<String>> allocationIds,

  /// Availability Zone where this specific NAT gateway configuration is active.
  required final pulumi.Input<String> availabilityZone,

  /// Availability Zone ID where this specific NAT gateway configuration is active
  required final pulumi.Input<String> availabilityZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationIds': allocationIds,
      'availabilityZone': availabilityZone,
      'availabilityZoneId': availabilityZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationIds: pulumi.decodeInput(
        map['allocationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
