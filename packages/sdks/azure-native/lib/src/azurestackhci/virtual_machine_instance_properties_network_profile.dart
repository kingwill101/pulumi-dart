// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_arm_reference.dart';

/// NetworkProfile - describes the network configuration the virtual machine instance
class const VirtualMachineInstancePropertiesNetworkProfile({
  /// NetworkInterfaces - list of network interfaces to be attached to the virtual machine instance
  final pulumi.Input<List<NetworkInterfaceArmReference>?>? networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceArmReference>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceArmReference,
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
          NetworkInterfaceArmReference.fromMap,
        ),
      ),
    );
  }
}
