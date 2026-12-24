// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logical_network_arm_reference_response.dart';

/// InterfaceIPConfigurationPropertiesFormat properties of IP configuration.
class const IPConfigurationPropertiesResponse({
  /// Gateway for network interface
  required final pulumi.Input<String> gateway,

  /// prefixLength for network interface
  required final pulumi.Input<String> prefixLength,

  /// PrivateIPAddress - Private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// Subnet - Name of Subnet bound to the IP configuration.
  final pulumi.Input<LogicalNetworkArmReferenceResponse?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': gateway,
      'prefixLength': prefixLength,
      'privateIPAddress': ?privateIPAddress,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            LogicalNetworkArmReferenceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeInput(map['gateway'], pulumi.decodeString),
      prefixLength: pulumi.decodeInput(
        map['prefixLength'],
        pulumi.decodeString,
      ),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        LogicalNetworkArmReferenceResponse.fromMap,
      ),
    );
  }
}
