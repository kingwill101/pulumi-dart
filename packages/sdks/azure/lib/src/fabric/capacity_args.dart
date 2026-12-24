// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_sku.dart';

/// {@template pulumi_fabric_capacity_capacity_args_doc}
/// The set of arguments for Capacity.
/// {@endtemplate}
/// {@macro pulumi_fabric_capacity_capacity_args_doc}
class const CapacityArgs({
  /// An array of administrator user identities. The member must be an Entra user or a service principal.
  ///
  /// &gt; **Note:** If the member is an Entra user, use user principal name (UPN) format. If the user is a service principal, use object ID.
  final pulumi.Input<List<String>?>? administrationMembers,

  /// The supported Azure location where the Fabric Capacity exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for the Fabric Capacity. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group in which to create the Fabric Capacity. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `sku` block as defined below.
  required final pulumi.Input<CapacitySku> sku,

  /// A mapping of tags to assign to the Fabric Capacity.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrationMembers': ?administrationMembers,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<CapacitySku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrationMembers: pulumi.decodeOptionalInput(
        map['administrationMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], CapacitySku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
