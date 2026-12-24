// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'single_node_virtual_instance_single_server_configuration_virtual_machine_configuration_image.dart';
import 'single_node_virtual_instance_single_server_configuration_virtual_machine_configuration_os_profile.dart';

class const SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfiguration({
  /// An `image` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfigurationImage
  >
  image,

  /// An `osProfile` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfigurationOsProfile
  >
  osProfile,

  /// The size of the Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image':
          pulumi.Input.mapInputValue<
            SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfigurationImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'osProfile':
          pulumi.Input.mapInputValue<
            SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfigurationOsProfile,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'virtualMachineSize': virtualMachineSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeObjectInput(
        map['image'],
        SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfigurationImage
            .fromMap,
      ),
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineConfigurationOsProfile
            .fromMap,
      ),
      virtualMachineSize: pulumi.decodeInput(
        map['virtualMachineSize'],
        pulumi.decodeString,
      ),
    );
  }
}
