// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a network interface reference properties.
class const NetworkInterfaceReferencePropertiesResponse({
  /// Specify what happens to the network interface when the VM is deleted
  final pulumi.Input<String?>? deleteOption,

  /// Specifies the primary network interface in case the virtual machine has more than 1 network interface.
  final pulumi.Input<bool?>? primary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOption': ?deleteOption,
      'primary': ?primary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        pulumi.decodeString,
      ),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
    );
  }
}
