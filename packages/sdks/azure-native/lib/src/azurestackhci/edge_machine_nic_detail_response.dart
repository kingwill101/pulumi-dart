// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Interface Card (NIC) Details of edge machine.
class EdgeMachineNicDetailResponse {
  /// Adapter Name of NIC
  final pulumi.Input<String> adapterName;

  /// Component Id of NIC
  final pulumi.Input<String> componentId;

  /// Default Gateway of NIC
  final pulumi.Input<String> defaultGateway;

  /// Default Isolation of Management NIC
  final pulumi.Input<String> defaultIsolationId;

  /// DNS Servers for NIC
  final pulumi.Input<List<String>> dnsServers;

  /// Driver Version of NIC
  final pulumi.Input<String> driverVersion;

  /// Interface Description of NIC
  final pulumi.Input<String> interfaceDescription;

  /// Subnet Mask of NIC
  final pulumi.Input<String> ip4Address;

  /// MAC address information of NIC.
  final pulumi.Input<String> macAddress;

  /// The status of NIC, up, disconnected.
  final pulumi.Input<String> nicStatus;

  /// The type of NIC, physical, virtual, management.
  final pulumi.Input<String> nicType;

  /// Describes the RDMA capability of the network adapter.
  final pulumi.Input<String> rdmaCapability;

  /// The slot attached to the NIC.
  final pulumi.Input<String> slot;

  /// Subnet Mask of NIC
  final pulumi.Input<String> subnetMask;

  /// The switch attached to the NIC, if any.
  final pulumi.Input<String> switchName;

  /// The VLAN ID of the physical NIC.
  final pulumi.Input<String> vlanId;

  /// Creates a new [EdgeMachineNicDetailResponse].
  /// [adapterName] Adapter Name of NIC
  /// [componentId] Component Id of NIC
  /// [defaultGateway] Default Gateway of NIC
  /// [defaultIsolationId] Default Isolation of Management NIC
  /// [dnsServers] DNS Servers for NIC
  /// [driverVersion] Driver Version of NIC
  /// [interfaceDescription] Interface Description of NIC
  /// [ip4Address] Subnet Mask of NIC
  /// [macAddress] MAC address information of NIC.
  /// [nicStatus] The status of NIC, up, disconnected.
  /// [nicType] The type of NIC, physical, virtual, management.
  /// [rdmaCapability] Describes the RDMA capability of the network adapter.
  /// [slot] The slot attached to the NIC.
  /// [subnetMask] Subnet Mask of NIC
  /// [switchName] The switch attached to the NIC, if any.
  /// [vlanId] The VLAN ID of the physical NIC.
  new({
    required this.adapterName,
    required this.componentId,
    required this.defaultGateway,
    required this.defaultIsolationId,
    required this.dnsServers,
    required this.driverVersion,
    required this.interfaceDescription,
    required this.ip4Address,
    required this.macAddress,
    required this.nicStatus,
    required this.nicType,
    pulumi.Input<String>? rdmaCapability,
    required this.slot,
    required this.subnetMask,
    required this.switchName,
    required this.vlanId,
  }) : rdmaCapability = rdmaCapability ?? pulumi.Input.fromValue('Disabled');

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
      'rdmaCapability': rdmaCapability,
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
      rdmaCapability: pulumi.decodeInput(
        map['rdmaCapability'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      subnetMask: pulumi.decodeInput(map['subnetMask'], pulumi.decodeString),
      switchName: pulumi.decodeInput(map['switchName'], pulumi.decodeString),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeString),
    );
  }
}
