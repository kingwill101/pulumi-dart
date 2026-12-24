// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The NIC Detail of a device.
class const NicDetailResponse({
  /// Adapter Name of NIC
  final pulumi.Input<String?>? adapterName,

  /// Component Id of NIC
  final pulumi.Input<String?>? componentId,

  /// Default Gateway of NIC
  final pulumi.Input<String?>? defaultGateway,

  /// Default Isolation of Management NIC
  final pulumi.Input<String?>? defaultIsolationId,

  /// DNS Servers for NIC
  final pulumi.Input<List<String>?>? dnsServers,

  /// Driver Version of NIC
  final pulumi.Input<String?>? driverVersion,

  /// Interface Description of NIC
  final pulumi.Input<String?>? interfaceDescription,

  /// Subnet Mask of NIC
  final pulumi.Input<String?>? ip4Address,

  /// Subnet Mask of NIC
  final pulumi.Input<String?>? subnetMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapterName': ?adapterName,
      'componentId': ?componentId,
      'defaultGateway': ?defaultGateway,
      'defaultIsolationId': ?defaultIsolationId,
      'dnsServers': ?dnsServers,
      'driverVersion': ?driverVersion,
      'interfaceDescription': ?interfaceDescription,
      'ip4Address': ?ip4Address,
      'subnetMask': ?subnetMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapterName: pulumi.decodeOptionalInput(
        map['adapterName'],
        pulumi.decodeString,
      ),
      componentId: pulumi.decodeOptionalInput(
        map['componentId'],
        pulumi.decodeString,
      ),
      defaultGateway: pulumi.decodeOptionalInput(
        map['defaultGateway'],
        pulumi.decodeString,
      ),
      defaultIsolationId: pulumi.decodeOptionalInput(
        map['defaultIsolationId'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      driverVersion: pulumi.decodeOptionalInput(
        map['driverVersion'],
        pulumi.decodeString,
      ),
      interfaceDescription: pulumi.decodeOptionalInput(
        map['interfaceDescription'],
        pulumi.decodeString,
      ),
      ip4Address: pulumi.decodeOptionalInput(
        map['ip4Address'],
        pulumi.decodeString,
      ),
      subnetMask: pulumi.decodeOptionalInput(
        map['subnetMask'],
        pulumi.decodeString,
      ),
    );
  }
}
