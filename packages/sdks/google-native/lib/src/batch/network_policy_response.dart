// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_response.dart';

/// NetworkPolicy describes VM instance network configurations.
class const NetworkPolicyResponse({
  /// Network configurations.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          pulumi.Input.mapInputValue<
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
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
    );
  }
}
