// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Availability Set model
class const VirtualMachineInstancePropertiesResponseAvailabilitySets({
  /// Gets the ARM Id of the microsoft.scvmm/availabilitySets resource.
  final pulumi.Input<String?>? id,

  /// Gets or sets the name of the availability set.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
