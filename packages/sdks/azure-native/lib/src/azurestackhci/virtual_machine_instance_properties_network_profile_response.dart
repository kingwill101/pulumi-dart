// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_arm_reference_response.dart';

/// NetworkProfile - describes the network configuration the virtual machine instance
class const VirtualMachineInstancePropertiesNetworkProfileResponse({
  /// NetworkInterfaces - list of network interfaces to be attached to the virtual machine instance
  final pulumi.Input<List<NetworkInterfaceArmReferenceResponse>?>?
  networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceArmReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceArmReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceArmReferenceResponse.fromMap,
        ),
      ),
    );
  }
}
