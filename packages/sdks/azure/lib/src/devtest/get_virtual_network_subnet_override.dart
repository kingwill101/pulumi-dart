// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNetworkSubnetOverride({
  /// The name of the subnet.
  required final pulumi.Input<String> labSubnetName,

  /// The resource identifier for the subnet.
  required final pulumi.Input<String> resourceId,

  /// Indicates if the subnet can be used for VM creation.  Possible values are `Allow`, `Default` and `Deny`.
  required final pulumi.Input<String> useInVmCreationPermission,
  required final pulumi.Input<String> usePublicIpAddressPermission,

  /// The virtual network pool associated with this subnet.
  required final pulumi.Input<String> virtualNetworkPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labSubnetName': labSubnetName,
      'resourceId': resourceId,
      'useInVmCreationPermission': useInVmCreationPermission,
      'usePublicIpAddressPermission': usePublicIpAddressPermission,
      'virtualNetworkPoolName': virtualNetworkPoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labSubnetName: pulumi.decodeInput(
        map['labSubnetName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      useInVmCreationPermission: pulumi.decodeInput(
        map['useInVmCreationPermission'],
        pulumi.decodeString,
      ),
      usePublicIpAddressPermission: pulumi.decodeInput(
        map['usePublicIpAddressPermission'],
        pulumi.decodeString,
      ),
      virtualNetworkPoolName: pulumi.decodeInput(
        map['virtualNetworkPoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
