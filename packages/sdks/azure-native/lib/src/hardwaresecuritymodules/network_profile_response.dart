// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference_response.dart';
import 'network_interface_response.dart';

/// The network profile definition.
class const NetworkProfileResponse({
  /// Specifies the list of resource Ids for the network interfaces associated with the dedicated HSM.
  final pulumi.Input<List<NetworkInterfaceResponse>?>? networkInterfaces,

  /// Specifies the identifier of the subnet.
  final pulumi.Input<ApiEntityReferenceResponse?>? subnet,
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
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReferenceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        ApiEntityReferenceResponse.fromMap,
      ),
    );
  }
}
