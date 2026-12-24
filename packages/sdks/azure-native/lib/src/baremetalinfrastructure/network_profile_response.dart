// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_response.dart';

/// Specifies the network settings for the Azure Bare Metal Instance disks.
class const NetworkProfileResponse({
  /// Specifies the circuit id for connecting to express route.
  final pulumi.Input<String?>? circuitId,

  /// Specifies the network interfaces for the Azure Bare Metal Instance.
  final pulumi.Input<List<NetworkInterfaceResponse>?>? networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuitId': ?circuitId,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
    );
  }
}
