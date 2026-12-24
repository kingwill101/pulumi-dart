// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_relationships_get_service_group_member_relationship_args_doc}
/// Arguments for getServiceGroupMemberRelationship.
/// {@endtemplate}
/// {@macro pulumi_relationships_get_service_group_member_relationship_args_doc}
class const GetServiceGroupMemberRelationshipArgs({
  /// Name of ServiceGroupMember relationship.
  required final pulumi.Input<String> name,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'resourceUri': resourceUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
