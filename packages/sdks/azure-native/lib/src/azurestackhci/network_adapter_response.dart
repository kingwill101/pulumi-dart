// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_address_range_response.dart';

/// Network adapter configuration.
class const NetworkAdapterResponse({
  /// Adapter Name.
  final pulumi.Input<String?>? adapterName,

  /// Array of DNS addresses.
  final pulumi.Input<List<String>?>? dnsAddressArray,

  /// Gateway id.
  final pulumi.Input<String?>? gateway,

  /// IP address.
  final pulumi.Input<String?>? ipAddress,

  /// IP address range.
  final pulumi.Input<IpAddressRangeResponse?>? ipAddressRange,

  /// Type of IP assignment.
  required final pulumi.Input<String> ipAssignmentType,

  /// MAC address.
  final pulumi.Input<String?>? macAddress,

  /// Subnet mask.
  final pulumi.Input<String?>? subnetMask,

  /// VLAN ID for the network setup.
  final pulumi.Input<String?>? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapterName': ?adapterName,
      'dnsAddressArray': ?dnsAddressArray,
      'gateway': ?gateway,
      'ipAddress': ?ipAddress,
      'ipAddressRange':
          ?pulumi.Input.mapOptionalInputValue<
            IpAddressRangeResponse,
            Map<String, dynamic>
          >(ipAddressRange, (value) => value.toMap()),
      'ipAssignmentType': ipAssignmentType,
      'macAddress': ?macAddress,
      'subnetMask': ?subnetMask,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapterName: pulumi.decodeOptionalInput(
        map['adapterName'],
        pulumi.decodeString,
      ),
      dnsAddressArray: pulumi.decodeOptionalInput(
        map['dnsAddressArray'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipAddressRange: pulumi.decodeOptionalObjectInput(
        map['ipAddressRange'],
        IpAddressRangeResponse.fromMap,
      ),
      ipAssignmentType: pulumi.decodeInput(
        map['ipAssignmentType'],
        pulumi.decodeString,
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      subnetMask: pulumi.decodeOptionalInput(
        map['subnetMask'],
        pulumi.decodeString,
      ),
      vlanId: pulumi.decodeOptionalInput(map['vlanId'], pulumi.decodeString),
    );
  }
}
