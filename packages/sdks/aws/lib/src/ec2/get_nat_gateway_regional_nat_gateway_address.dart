// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNatGatewayRegionalNatGatewayAddress({
  /// Allocation ID of the Elastic IP address.
  required final pulumi.Input<String> allocationId,

  /// Association ID of the Elastic IP address.
  required final pulumi.Input<String> associationId,

  /// Availability Zone where this specific NAT gateway configuration is active.
  required final pulumi.Input<String> availabilityZone,

  /// Availability Zone ID where this specific NAT gateway configuration is active
  required final pulumi.Input<String> availabilityZoneId,

  /// ID of the network interface.
  required final pulumi.Input<String> networkInterfaceId,

  /// Public IP address.
  required final pulumi.Input<String> publicIp,

  /// Status of the NAT gateway address.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': allocationId,
      'associationId': associationId,
      'availabilityZone': availabilityZone,
      'availabilityZoneId': availabilityZoneId,
      'networkInterfaceId': networkInterfaceId,
      'publicIp': publicIp,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      associationId: pulumi.decodeInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeInput(map['publicIp'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
