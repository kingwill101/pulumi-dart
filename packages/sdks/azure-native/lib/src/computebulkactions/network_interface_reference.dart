// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_reference_properties.dart';

/// Describes a network interface reference.
class const NetworkInterfaceReference({
  /// The ID of the sub-resource.
  final pulumi.Input<String?>? id,

  /// Describes a network interface reference properties.
  final pulumi.Input<NetworkInterfaceReferenceProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceReferenceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NetworkInterfaceReferenceProperties.fromMap,
      ),
    );
  }
}
