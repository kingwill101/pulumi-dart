// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_group_member_relationship_properties.dart';

/// {@template pulumi_relationships_service_group_member_relationship_args_doc}
/// The set of arguments for ServiceGroupMemberRelationship.
/// {@endtemplate}
/// {@macro pulumi_relationships_service_group_member_relationship_args_doc}
class const ServiceGroupMemberRelationshipArgs({
  /// Name of ServiceGroupMember relationship.
  final pulumi.Input<String?>? name,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ServiceGroupMemberRelationshipProperties?>? properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceGroupMemberRelationshipProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ServiceGroupMemberRelationshipProperties.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
