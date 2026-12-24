// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'association_subnet.dart';

/// {@template pulumi_servicenetworking_associations_interface_args_doc}
/// The set of arguments for AssociationsInterface.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_associations_interface_args_doc}
class const AssociationsInterfaceArgs({
  /// Name of Association
  final pulumi.Input<String?>? associationName,

  /// Association Type
  required final pulumi.Input<dynamic> associationType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Association Subnet
  final pulumi.Input<AssociationSubnet?>? subnet,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// traffic controller name for path
  required final pulumi.Input<String> trafficControllerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationName': ?associationName,
      'associationType': associationType,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            AssociationSubnet,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'tags': ?tags,
      'trafficControllerName': trafficControllerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationName: pulumi.decodeOptionalInput(
        map['associationName'],
        pulumi.decodeString,
      ),
      associationType: pulumi.decodeInput(
        map['associationType'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        AssociationSubnet.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficControllerName: pulumi.decodeInput(
        map['trafficControllerName'],
        pulumi.decodeString,
      ),
    );
  }
}
