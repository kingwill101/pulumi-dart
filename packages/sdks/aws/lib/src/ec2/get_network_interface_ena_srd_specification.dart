// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_interface_ena_srd_specification_ena_srd_udp_specification.dart';

class const GetNetworkInterfaceEnaSrdSpecification({
  /// Whether ENA Express is enabled for the network interface.
  required final pulumi.Input<bool> enaSrdEnabled,

  /// ENA Express UDP configuration. See below.
  required final pulumi.Input<
    List<GetNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification>
  >
  enaSrdUdpSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enaSrdEnabled': enaSrdEnabled,
      'enaSrdUdpSpecifications':
          pulumi.Input.mapInputValue<
            List<GetNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification>,
            List<Map<String, dynamic>>
          >(
            enaSrdUdpSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enaSrdEnabled: pulumi.decodeInput(
        map['enaSrdEnabled'],
        pulumi.decodeBool,
      ),
      enaSrdUdpSpecifications: pulumi.decodeInput(
        map['enaSrdUdpSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification.fromMap,
        ),
      ),
    );
  }
}
