// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_schema_properties.dart';

/// A Machine Learning compute based on Azure Virtual Machines.
class const VirtualMachine({
  /// Location for the underlying compute
  final pulumi.Input<String?>? computeLocation,

  /// The type of compute
  /// Expected value is 'VirtualMachine'.
  required final pulumi.Input<String> computeType,

  /// The description of the Machine Learning compute.
  final pulumi.Input<String?>? description,

  /// Opt-out of local authentication and ensure customers can use only MSI and AAD exclusively for authentication.
  final pulumi.Input<bool?>? disableLocalAuth,
  final pulumi.Input<VirtualMachineSchemaProperties?>? properties,

  /// ARM resource id of the underlying compute
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeLocation': ?computeLocation,
      'computeType': computeType,
      'description': ?description,
      'disableLocalAuth': ?disableLocalAuth,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineSchemaProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeLocation: pulumi.decodeOptionalInput(
        map['computeLocation'],
        pulumi.decodeString,
      ),
      computeType: pulumi.decodeInput(map['computeType'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualMachineSchemaProperties.fromMap,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
