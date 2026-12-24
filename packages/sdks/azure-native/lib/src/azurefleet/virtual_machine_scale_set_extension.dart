// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_scale_set_extension_properties.dart';

/// Describes a Virtual Machine Scale Set Extension.
class const VirtualMachineScaleSetExtension({
  /// The name of the extension.
  final pulumi.Input<String?>? name,

  /// Describes the properties of a Virtual Machine Scale Set Extension.
  final pulumi.Input<VirtualMachineScaleSetExtensionProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetExtensionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualMachineScaleSetExtensionProperties.fromMap,
      ),
    );
  }
}
