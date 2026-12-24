// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_three_tier_configuration_resource_names_application_server_virtual_machine.dart';

class const ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServer({
  /// The full name for the availability set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? availabilitySetName,

  /// One or more `virtualMachine` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    List<
      ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachine
    >?
  >?
  virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySetName': ?availabilitySetName,
      'virtualMachines':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachine
            >,
            List<Map<String, dynamic>>
          >(
            virtualMachines,
            (value) =>
                pulumi.Input.encodeList<
                  ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachine,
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
          ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachine
              .fromMap,
        ),
      ),
    );
  }
}
