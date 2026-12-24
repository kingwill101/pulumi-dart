// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NatGatewayRegionalNatGatewayAddress({
  /// Allocation ID of the Elastic IP address for the NAT Gateway. Required when `connectivityType` is set to `public` and `availabilityMode` is set to `zonal`. When `availabilityMode` is set to `regional`, this must not be set; instead, use the `availabilityZoneAddress` block to specify EIPs for each AZ.
  final pulumi.Input<String?>? allocationId,

  /// Association ID of the Elastic IP address.
  final pulumi.Input<String?>? associationId,

  /// Availability Zone where this specific NAT gateway configuration is active.
  final pulumi.Input<String?>? availabilityZone,

  /// Availability Zone ID where this specific NAT gateway configuration is active
  final pulumi.Input<String?>? availabilityZoneId,

  /// ID of the network interface.
  final pulumi.Input<String?>? networkInterfaceId,

  /// Public IP address.
  final pulumi.Input<String?>? publicIp,

  /// Status of the NAT gateway address.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'associationId': ?associationId,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'networkInterfaceId': ?networkInterfaceId,
      'publicIp': ?publicIp,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptionalInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeOptionalInput(
        map['publicIp'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
