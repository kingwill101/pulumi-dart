// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logical_network_arm_reference.dart';

/// InterfaceIPConfigurationPropertiesFormat properties of IP configuration.
class const IPConfigurationProperties({
  /// PrivateIPAddress - Private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// Subnet - Name of Subnet bound to the IP configuration.
  final pulumi.Input<LogicalNetworkArmReference?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIPAddress': ?privateIPAddress,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            LogicalNetworkArmReference,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        LogicalNetworkArmReference.fromMap,
      ),
    );
  }
}
