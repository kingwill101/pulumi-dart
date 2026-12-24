// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_osniccustomization.dart';
import 'nictype.dart';
import 'virtual_network.dart';

/// Virtual NIC model
class const VirtualNic({
  /// guest OS customization for nic
  final pulumi.Input<GuestOSNICCustomization?>? customization,

  /// NIC ip address
  final pulumi.Input<List<String>?>? ipAddresses,

  /// NIC MAC address
  final pulumi.Input<String?>? macAddress,

  /// Virtual Network
  required final pulumi.Input<VirtualNetwork> network,

  /// NIC type
  required final pulumi.Input<NICType> nicType,

  /// Is NIC powered on/off on boot
  final pulumi.Input<bool?>? powerOnBoot,

  /// NIC id
  final pulumi.Input<String?>? virtualNicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customization':
          ?pulumi.Input.mapOptionalInputValue<
            GuestOSNICCustomization,
            Map<String, dynamic>
          >(customization, (value) => value.toMap()),
      'ipAddresses': ?ipAddresses,
      'macAddress': ?macAddress,
      'network':
          pulumi.Input.mapInputValue<VirtualNetwork, Map<String, dynamic>>(
            network,
            (value) => value.toMap(),
          ),
      'nicType': pulumi.Input.mapInputValue<NICType, String>(
        nicType,
        (value) => value.wireValue,
      ),
      'powerOnBoot': ?powerOnBoot,
      'virtualNicId': ?virtualNicId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customization: pulumi.decodeOptionalObjectInput(
        map['customization'],
        GuestOSNICCustomization.fromMap,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeObjectInput(map['network'], VirtualNetwork.fromMap),
      nicType: pulumi.decodeEnumInput(map['nicType'], NICType.fromValue),
      powerOnBoot: pulumi.decodeOptionalInput(
        map['powerOnBoot'],
        pulumi.decodeBool,
      ),
      virtualNicId: pulumi.decodeOptionalInput(
        map['virtualNicId'],
        pulumi.decodeString,
      ),
    );
  }
}
