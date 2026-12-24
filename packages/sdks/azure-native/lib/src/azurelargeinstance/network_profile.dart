// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_address.dart';

/// Specifies the network settings for the Azure Large Instance disks.
class const NetworkProfile({
  /// Specifies the circuit id for connecting to express route.
  final pulumi.Input<String?>? circuitId,

  /// Specifies the network interfaces for the Azure Large Instance.
  final pulumi.Input<List<IpAddress>?>? networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuitId': ?circuitId,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddress>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) => pulumi.Input.encodeList<IpAddress, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuitId: pulumi.decodeOptionalInput(
        map['circuitId'],
        pulumi.decodeString,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(value, IpAddress.fromMap),
      ),
    );
  }
}
