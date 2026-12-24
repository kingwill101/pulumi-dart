// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logical_network_interface_response.dart';

/// Each logical interface represents a logical abstraction of the underlying physical interface (for eg. bond, nic) of the instance. Each logical interface can effectively map to multiple network-IP pairs and still be mapped to one underlying physical interface.
class const GoogleCloudBaremetalsolutionV2LogicalInterfaceResponse({
  /// The index of the logical interface mapping to the index of the hardware bond or nic on the chosen network template. This field is deprecated.
  required final pulumi.Input<int> interfaceIndex,

  /// List of logical network interfaces within a logical interface.
  required final pulumi.Input<List<LogicalNetworkInterfaceResponse>>
  logicalNetworkInterfaces,

  /// Interface name. This is of syntax or and forms part of the network template name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interfaceIndex': interfaceIndex,
      'logicalNetworkInterfaces':
          pulumi.Input.mapInputValue<
            List<LogicalNetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            logicalNetworkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  LogicalNetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interfaceIndex: pulumi.decodeInput(
        map['interfaceIndex'],
        pulumi.decodeInt,
      ),
      logicalNetworkInterfaces: pulumi.decodeInput(
        map['logicalNetworkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          LogicalNetworkInterfaceResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
