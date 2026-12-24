// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInterfaceAssociation({
  /// Allocation ID.
  required final pulumi.Input<String> allocationId,

  /// Association ID.
  required final pulumi.Input<String> associationId,

  /// Carrier IP address associated with the network interface. This attribute is only set when the network interface is in a subnet which is associated with a Wavelength Zone.
  required final pulumi.Input<String> carrierIp,

  /// Customer-owned IP address.
  required final pulumi.Input<String> customerOwnedIp,

  /// ID of the Elastic IP address owner.
  required final pulumi.Input<String> ipOwnerId,

  /// Public DNS name.
  required final pulumi.Input<String> publicDnsName,

  /// Address of the Elastic IP address bound to the network interface.
  required final pulumi.Input<String> publicIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': allocationId,
      'associationId': associationId,
      'carrierIp': carrierIp,
      'customerOwnedIp': customerOwnedIp,
      'ipOwnerId': ipOwnerId,
      'publicDnsName': publicDnsName,
      'publicIp': publicIp,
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
      carrierIp: pulumi.decodeInput(map['carrierIp'], pulumi.decodeString),
      customerOwnedIp: pulumi.decodeInput(
        map['customerOwnedIp'],
        pulumi.decodeString,
      ),
      ipOwnerId: pulumi.decodeInput(map['ipOwnerId'], pulumi.decodeString),
      publicDnsName: pulumi.decodeInput(
        map['publicDnsName'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeInput(map['publicIp'], pulumi.decodeString),
    );
  }
}
