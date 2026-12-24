// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_get_groups_get_groups_args_doc}
/// Arguments for getGroups.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_get_groups_get_groups_args_doc}
class const GetGroupsArgs({
  /// The parent resource under which to list all Groups. Must be of the form identitysources/{identity_source_id} for external- identity-mapped groups or customers/{customer_id} for Google Groups.
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parent': parent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(parent: pulumi.decodeInput(map['parent'], pulumi.decodeString));
  }
}
