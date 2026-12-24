// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_resource_names_response.dart';

/// The full resource names object for application layer resources. The number of entries in this list should be equal to the number VMs to be created for application layer.
class const ApplicationServerFullResourceNamesResponse({
  /// The full name for availability set. In case name is not provided, it will be defaulted to {SID}-App-AvSet.
  final pulumi.Input<String?>? availabilitySetName,

  /// The list of virtual machine naming details.
  final pulumi.Input<List<VirtualMachineResourceNamesResponse>?>?
  virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySetName': ?availabilitySetName,
      'virtualMachines':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineResourceNamesResponse>,
            List<Map<String, dynamic>>
          >(
            virtualMachines,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineResourceNamesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySetName: pulumi.decodeOptionalInput(
        map['availabilitySetName'],
        pulumi.decodeString,
      ),
      virtualMachines: pulumi.decodeOptionalInput(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineResourceNamesResponse.fromMap,
        ),
      ),
    );
  }
}
