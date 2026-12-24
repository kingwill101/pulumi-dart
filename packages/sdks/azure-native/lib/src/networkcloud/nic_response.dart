// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lldp_neighbor_response.dart';

class const NicResponse({
  /// The information about the device connected to this NIC.
  required final pulumi.Input<LldpNeighborResponse> lldpNeighbor,

  /// The MAC address associated with this NIC.
  required final pulumi.Input<String> macAddress,

  /// The name of the NIC/interface.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lldpNeighbor':
          pulumi.Input.mapInputValue<
            LldpNeighborResponse,
            Map<String, dynamic>
          >(lldpNeighbor, (value) => value.toMap()),
      'macAddress': macAddress,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lldpNeighbor: pulumi.decodeObjectInput(
        map['lldpNeighbor'],
        LldpNeighborResponse.fromMap,
      ),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
