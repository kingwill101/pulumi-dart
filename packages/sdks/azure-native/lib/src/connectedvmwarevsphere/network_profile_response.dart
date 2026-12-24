// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_response.dart';

/// Specifies the network interfaces of the virtual machine.
class const NetworkProfileResponse({
  /// Gets or sets the list of network interfaces associated with the virtual machine.
  final pulumi.Input<List<NetworkInterfaceResponse>?>? networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
    );
  }
}
