// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_ena_srd_specification_ena_srd_udp_specification.dart';

class const NetworkInterfaceEnaSrdSpecification({
  /// Whether ENA Express is enabled for the network interface.
  final pulumi.Input<bool?>? enaSrdEnabled,

  /// Configures ENA Express for UDP network traffic. See `enaSrdUdpSpecification` Block below for more details.
  final pulumi.Input<
    NetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification?
  >?
  enaSrdUdpSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enaSrdEnabled': ?enaSrdEnabled,
      'enaSrdUdpSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification,
            Map<String, dynamic>
          >(enaSrdUdpSpecification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enaSrdEnabled: pulumi.decodeOptionalInput(
        map['enaSrdEnabled'],
        pulumi.decodeBool,
      ),
      enaSrdUdpSpecification: pulumi.decodeOptionalObjectInput(
        map['enaSrdUdpSpecification'],
        NetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification.fromMap,
      ),
    );
  }
}
