// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_network_configuration_egress_configuration.dart';
import 'service_network_configuration_ingress_configuration.dart';

class const ServiceNetworkConfiguration({
  /// Network configuration settings for outbound message traffic. See `egressConfiguration` below.
  final pulumi.Input<ServiceNetworkConfigurationEgressConfiguration?>?
  egressConfiguration,

  /// Network configuration settings for inbound network traffic. See `ingressConfiguration` below.
  final pulumi.Input<ServiceNetworkConfigurationIngressConfiguration?>?
  ingressConfiguration,

  /// App Runner provides you with the option to choose between IP version 4 (IPv4) and dual stack (IPv4 and IPv6) for your incoming public network configuration. Valid values: `IPV4`, `DUAL_STACK`. Default: `IPV4`.
  final pulumi.Input<String?>? ipAddressType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceNetworkConfigurationEgressConfiguration,
            Map<String, dynamic>
          >(egressConfiguration, (value) => value.toMap()),
      'ingressConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceNetworkConfigurationIngressConfiguration,
            Map<String, dynamic>
          >(ingressConfiguration, (value) => value.toMap()),
      'ipAddressType': ?ipAddressType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressConfiguration: pulumi.decodeOptionalObjectInput(
        map['egressConfiguration'],
        ServiceNetworkConfigurationEgressConfiguration.fromMap,
      ),
      ingressConfiguration: pulumi.decodeOptionalObjectInput(
        map['ingressConfiguration'],
        ServiceNetworkConfigurationIngressConfiguration.fromMap,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
    );
  }
}
