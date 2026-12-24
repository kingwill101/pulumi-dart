// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_three_tier_configuration_resource_names_application_server_virtual_machine_data_disk.dart';

class const ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachine({
  /// One or more `dataDisk` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    List<
      ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachineDataDisk
    >?
  >?
  dataDisks,

  /// The full name of the host of the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hostName,

  /// A list of full names for the Network Interface of the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? networkInterfaceNames,

  /// The full name of the OS Disk attached to the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? osDiskName,

  /// The full name of the Virtual Machine in a single server SAP system. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachineDataDisk
            >,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachineDataDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostName': ?hostName,
      'networkInterfaceNames': ?networkInterfaceNames,
      'osDiskName': ?osDiskName,
      'virtualMachineName': ?virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachineDataDisk
              .fromMap,
        ),
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      networkInterfaceNames: pulumi.decodeOptionalInput(
        map['networkInterfaceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osDiskName: pulumi.decodeOptionalInput(
        map['osDiskName'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeOptionalInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
