// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_osniccustomization_response.dart';
import 'virtual_network_response.dart';

/// Virtual NIC model
class const VirtualNicResponse({
  /// guest OS customization for nic
  final pulumi.Input<GuestOSNICCustomizationResponse?>? customization,

  /// NIC ip address
  final pulumi.Input<List<String>?>? ipAddresses,

  /// NIC MAC address
  final pulumi.Input<String?>? macAddress,

  /// Virtual Network
  required final pulumi.Input<VirtualNetworkResponse> network,

  /// NIC type
  required final pulumi.Input<String> nicType,

  /// Is NIC powered on/off on boot
  final pulumi.Input<bool?>? powerOnBoot,

  /// NIC id
  final pulumi.Input<String?>? virtualNicId,

  /// NIC name
  required final pulumi.Input<String> virtualNicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customization':
          ?pulumi.Input.mapOptionalInputValue<
            GuestOSNICCustomizationResponse,
            Map<String, dynamic>
          >(customization, (value) => value.toMap()),
      'ipAddresses': ?ipAddresses,
      'macAddress': ?macAddress,
      'network':
          pulumi.Input.mapInputValue<
            VirtualNetworkResponse,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'nicType': nicType,
      'powerOnBoot': ?powerOnBoot,
      'virtualNicId': ?virtualNicId,
      'virtualNicName': virtualNicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customization: pulumi.decodeOptionalObjectInput(
        map['customization'],
        GuestOSNICCustomizationResponse.fromMap,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeObjectInput(
        map['network'],
        VirtualNetworkResponse.fromMap,
      ),
      nicType: pulumi.decodeInput(map['nicType'], pulumi.decodeString),
      powerOnBoot: pulumi.decodeOptionalInput(
        map['powerOnBoot'],
        pulumi.decodeBool,
      ),
      virtualNicId: pulumi.decodeOptionalInput(
        map['virtualNicId'],
        pulumi.decodeString,
      ),
      virtualNicName: pulumi.decodeInput(
        map['virtualNicName'],
        pulumi.decodeString,
      ),
    );
  }
}
