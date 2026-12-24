// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_machine_types_machine_type.dart';

/// Result data returned by getMachineTypes.
class const GetMachineTypesResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The list of machine types matching the provided filter. Structure is documented below.
  final List<GetMachineTypesMachineType>? machineTypes,
  final String? project,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'machineTypes': ?switch (machineTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMachineTypesMachineType,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      machineTypes: pulumi.decodeOptional(
        map['machineTypes'],
        (value) =>
            pulumi.decodeObjectList(value, GetMachineTypesMachineType.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
