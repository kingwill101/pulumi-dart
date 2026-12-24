// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_three_tier_configuration_application_server_configuration_virtual_machine_configuration_image.dart';
import 'three_tier_virtual_instance_three_tier_configuration_application_server_configuration_virtual_machine_configuration_os_profile.dart';

class const ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfiguration({
  /// An `image` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfigurationImage
  >
  image,

  /// An `osProfile` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfigurationOsProfile
  >
  osProfile,

  /// The size of the Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image':
          pulumi.Input.mapInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfigurationImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'osProfile':
          pulumi.Input.mapInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfigurationOsProfile,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'virtualMachineSize': virtualMachineSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeObjectInput(
        map['image'],
        ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfigurationImage
            .fromMap,
      ),
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfigurationOsProfile
            .fromMap,
      ),
      virtualMachineSize: pulumi.decodeInput(
        map['virtualMachineSize'],
        pulumi.decodeString,
      ),
    );
  }
}
