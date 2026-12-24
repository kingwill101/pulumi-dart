// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_network_nsp_association_args_doc}
/// The set of arguments for NspAssociation.
/// {@endtemplate}
/// {@macro pulumi_network_nsp_association_args_doc}
class const NspAssociationArgs({
  /// Access mode on the association.
  final pulumi.Input<dynamic>? accessMode,

  /// The name of the NSP association.
  final pulumi.Input<String?>? associationName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The name of the network security perimeter.
  required final pulumi.Input<String> networkSecurityPerimeterName,

  /// The PaaS resource to be associated.
  final pulumi.Input<SubResource?>? privateLinkResource,

  /// Profile id to which the PaaS resource is associated.
  final pulumi.Input<SubResource?>? profile,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'associationName': ?associationName,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkSecurityPerimeterName': networkSecurityPerimeterName,
      'privateLinkResource':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(privateLinkResource, (value) => value.toMap()),
      'profile':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(profile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptionalInput(
        map['accessMode'],
        (value) => value,
      ),
      associationName: pulumi.decodeOptionalInput(
        map['associationName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSecurityPerimeterName: pulumi.decodeInput(
        map['networkSecurityPerimeterName'],
        pulumi.decodeString,
      ),
      privateLinkResource: pulumi.decodeOptionalObjectInput(
        map['privateLinkResource'],
        SubResource.fromMap,
      ),
      profile: pulumi.decodeOptionalObjectInput(
        map['profile'],
        SubResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
