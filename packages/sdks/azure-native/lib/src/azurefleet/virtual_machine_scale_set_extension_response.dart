// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_scale_set_extension_properties_response.dart';

/// Describes a Virtual Machine Scale Set Extension.
class const VirtualMachineScaleSetExtensionResponse({
  /// Resource Id
  required final pulumi.Input<String> id,

  /// The name of the extension.
  final pulumi.Input<String?>? name,

  /// Describes the properties of a Virtual Machine Scale Set Extension.
  final pulumi.Input<VirtualMachineScaleSetExtensionPropertiesResponse?>?
  properties,

  /// Resource type
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetExtensionPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualMachineScaleSetExtensionPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
