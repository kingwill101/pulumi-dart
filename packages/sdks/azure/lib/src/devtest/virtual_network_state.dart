// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_subnet.dart';

/// Input properties used for looking up and filtering VirtualNetwork resources.
class const VirtualNetworkState({
  /// A description for the Virtual Network.
  final pulumi.Input<String?>? description,

  /// Specifies the name of the Dev Test Lab in which the Virtual Network should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? labName,

  /// Specifies the name of the Dev Test Virtual Network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the Dev Test Lab resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `subnet` block as defined below.
  final pulumi.Input<VirtualNetworkSubnet?>? subnet,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The unique immutable identifier of the Dev Test Virtual Network.
  final pulumi.Input<String?>? uniqueIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'labName': ?labName,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkSubnet,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'tags': ?tags,
      'uniqueIdentifier': ?uniqueIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labName: pulumi.decodeOptionalInput(map['labName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        VirtualNetworkSubnet.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uniqueIdentifier: pulumi.decodeOptionalInput(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
