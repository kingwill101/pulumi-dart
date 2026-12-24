// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference.dart';
import 'network_interface.dart';

/// The network profile definition.
class const NetworkProfile({
  /// Specifies the list of resource Ids for the network interfaces associated with the dedicated HSM.
  final pulumi.Input<List<NetworkInterface>?>? networkInterfaces,

  /// Specifies the identifier of the subnet.
  final pulumi.Input<ApiEntityReference?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<NetworkInterface, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReference,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(value, NetworkInterface.fromMap),
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        ApiEntityReference.fromMap,
      ),
    );
  }
}
