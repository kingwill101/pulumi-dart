// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NetworkDeviceData provides network-related details for the allocated device. This information may be filled by drivers or other components to configure or identify the device within a network context.
class const NetworkDeviceDataPatchResourceK8sIoV1beta1({
  /// HardwareAddress represents the hardware address (e.g. MAC Address) of the device's network interface.
  ///
  /// Must not be longer than 128 bytes.
  final pulumi.Input<String?>? hardwareAddress,

  /// InterfaceName specifies the name of the network interface associated with the allocated device. This might be the name of a physical or virtual network interface being configured in the pod.
  ///
  /// Must not be longer than 256 bytes.
  final pulumi.Input<String?>? interfaceName,

  /// IPs lists the network addresses assigned to the device's network interface. This can include both IPv4 and IPv6 addresses. The IPs are in the CIDR notation, which includes both the address and the associated subnet mask. e.g.: "192.0.2.5/24" for IPv4 and "2001:db8::5/64" for IPv6.
  ///
  /// Must not contain more than 16 entries.
  final pulumi.Input<List<String>?>? ips,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hardwareAddress': ?hardwareAddress,
      'interfaceName': ?interfaceName,
      'ips': ?ips,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hardwareAddress: pulumi.decodeOptionalInput(
        map['hardwareAddress'],
        pulumi.decodeString,
      ),
      interfaceName: pulumi.decodeOptionalInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
