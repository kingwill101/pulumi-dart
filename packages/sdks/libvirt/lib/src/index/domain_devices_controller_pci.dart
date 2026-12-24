// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_controller_pci_model.dart';

class const DomainDevicesControllerPci({
  /// Indicates whether the PCI controller device supports a 64-bit hole for PCI address space.
  final pulumi.Input<double?>? hole64,

  /// Specifies the unit for the 64-bit hole in the PCI address space for the device.
  final pulumi.Input<String?>? hole64Unit,

  /// Configures the model for the PCI controller device.
  final pulumi.Input<DomainDevicesControllerPciModel?>? model,

  /// Sets the target configuration for the PCI controller device.
  final pulumi.Input<Map<String, dynamic>?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hole64': ?hole64,
      'hole64Unit': ?hole64Unit,
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesControllerPciModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hole64: pulumi.decodeOptionalInput(map['hole64'], pulumi.decodeNumber),
      hole64Unit: pulumi.decodeOptionalInput(
        map['hole64Unit'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        DomainDevicesControllerPciModel.fromMap,
      ),
      target: pulumi.decodeOptionalInput(
        map['target'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
