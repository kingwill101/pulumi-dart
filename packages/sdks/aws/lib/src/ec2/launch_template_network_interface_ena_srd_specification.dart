// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_template_network_interface_ena_srd_specification_ena_srd_udp_specification.dart';

class const LaunchTemplateNetworkInterfaceEnaSrdSpecification({
  /// Whether to enable ENA Express. ENA Express uses AWS Scalable Reliable Datagram (SRD) technology to improve the performance of TCP traffic.
  final pulumi.Input<bool?>? enaSrdEnabled,

  /// Configuration for ENA Express UDP optimization. See details below.
  final pulumi.Input<
    LaunchTemplateNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification?
  >?
  enaSrdUdpSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enaSrdEnabled': ?enaSrdEnabled,
      'enaSrdUdpSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification,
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
        LaunchTemplateNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification
            .fromMap,
      ),
    );
  }
}
