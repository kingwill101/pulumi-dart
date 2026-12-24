// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// IP configuration of an Bastion Host.
class const BastionHostIPConfiguration({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Private IP allocation method.
  final pulumi.Input<dynamic>? privateIPAllocationMethod,

  /// Reference of the PublicIP resource. Null for private only bastion
  final pulumi.Input<SubResource?>? publicIPAddress,

  /// Reference of the subnet resource.
  required final pulumi.Input<SubResource> subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'subnet': pulumi.Input.mapInputValue<SubResource, Map<String, dynamic>>(
        subnet,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        (value) => value,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        SubResource.fromMap,
      ),
      subnet: pulumi.decodeObjectInput(map['subnet'], SubResource.fromMap),
    );
  }
}
