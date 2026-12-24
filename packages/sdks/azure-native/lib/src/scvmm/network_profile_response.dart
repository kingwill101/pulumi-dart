// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interfaces_response.dart';

/// Defines the resource properties.
class const NetworkProfileResponse({
  /// Gets or sets the list of network interfaces associated with the virtual machine.
  final pulumi.Input<List<NetworkInterfacesResponse>?>? networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfacesResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfacesResponse,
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
            pulumi.decodeObjectList(value, NetworkInterfacesResponse.fromMap),
      ),
    );
  }
}
