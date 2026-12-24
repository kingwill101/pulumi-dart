// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The NIC Detail of a device.
class const HciNicDetailResponse({
  /// Adapter Name of NIC
  required final pulumi.Input<String> adapterName,

  /// Component Id of NIC
  required final pulumi.Input<String> componentId,

  /// Default Gateway of NIC
  required final pulumi.Input<String> defaultGateway,

  /// Default Isolation of Management NIC
  required final pulumi.Input<String> defaultIsolationId,

  /// DNS Servers for NIC
  required final pulumi.Input<List<String>> dnsServers,

  /// Driver Version of NIC
  required final pulumi.Input<String> driverVersion,

  /// Interface Description of NIC
  required final pulumi.Input<String> interfaceDescription,

  /// Subnet Mask of NIC
  required final pulumi.Input<String> ip4Address,

  /// MAC address information of NIC.
  required final pulumi.Input<String> macAddress,

  /// The status of NIC, up, disconnected.
  required final pulumi.Input<String> nicStatus,

  /// The type of NIC, physical, virtual, management.
  required final pulumi.Input<String> nicType,

  /// The slot attached to the NIC.
  required final pulumi.Input<String> slot,

  /// Subnet Mask of NIC
  required final pulumi.Input<String> subnetMask,

  /// The switch attached to the NIC, if any.
  required final pulumi.Input<String> switchName,

  /// The VLAN ID of the physical NIC.
  required final pulumi.Input<String> vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapterName': adapterName,
      'componentId': componentId,
      'defaultGateway': defaultGateway,
      'defaultIsolationId': defaultIsolationId,
      'dnsServers': dnsServers,
      'driverVersion': driverVersion,
      'interfaceDescription': interfaceDescription,
      'ip4Address': ip4Address,
      'macAddress': macAddress,
      'nicStatus': nicStatus,
      'nicType': nicType,
      'slot': slot,
      'subnetMask': subnetMask,
      'switchName': switchName,
      'vlanId': vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapterName: pulumi.decodeInput(map['adapterName'], pulumi.decodeString),
      componentId: pulumi.decodeInput(map['componentId'], pulumi.decodeString),
      defaultGateway: pulumi.decodeInput(
        map['defaultGateway'],
        pulumi.decodeString,
      ),
      defaultIsolationId: pulumi.decodeInput(
        map['defaultIsolationId'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      driverVersion: pulumi.decodeInput(
        map['driverVersion'],
        pulumi.decodeString,
      ),
      interfaceDescription: pulumi.decodeInput(
        map['interfaceDescription'],
        pulumi.decodeString,
      ),
      ip4Address: pulumi.decodeInput(map['ip4Address'], pulumi.decodeString),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      nicStatus: pulumi.decodeInput(map['nicStatus'], pulumi.decodeString),
      nicType: pulumi.decodeInput(map['nicType'], pulumi.decodeString),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      subnetMask: pulumi.decodeInput(map['subnetMask'], pulumi.decodeString),
      switchName: pulumi.decodeInput(map['switchName'], pulumi.decodeString),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeString),
    );
  }
}
