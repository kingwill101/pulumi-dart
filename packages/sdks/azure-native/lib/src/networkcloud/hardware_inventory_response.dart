// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hardware_inventory_network_interface_response.dart';
import 'nic_response.dart';

class const HardwareInventoryResponse({
  /// Freeform data extracted from the environment about this machine. This information varies depending on the specific hardware and configuration.
  required final pulumi.Input<String> additionalHostInformation,

  /// The list of network interfaces and associated details for the bare metal machine.
  required final pulumi.Input<List<HardwareInventoryNetworkInterfaceResponse>>
  interfaces,

  /// Field Deprecated. Will be removed in an upcoming version. The list of network interface cards and associated details for the bare metal machine.
  required final pulumi.Input<List<NicResponse>> nics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalHostInformation': additionalHostInformation,
      'interfaces':
          pulumi.Input.mapInputValue<
            List<HardwareInventoryNetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            interfaces,
            (value) =>
                pulumi.Input.encodeList<
                  HardwareInventoryNetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nics':
          pulumi.Input.mapInputValue<
            List<NicResponse>,
            List<Map<String, dynamic>>
          >(
            nics,
            (value) =>
                pulumi.Input.encodeList<NicResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalHostInformation: pulumi.decodeInput(
        map['additionalHostInformation'],
        pulumi.decodeString,
      ),
      interfaces: pulumi.decodeInput(
        map['interfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          HardwareInventoryNetworkInterfaceResponse.fromMap,
        ),
      ),
      nics: pulumi.decodeInput(
        map['nics'],
        (value) => pulumi.decodeObjectList(value, NicResponse.fromMap),
      ),
    );
  }
}
