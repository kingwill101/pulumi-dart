// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_organization_members_args_doc}
/// Arguments for getOrganizationMembers.
/// {@endtemplate}
/// {@macro pulumi_index_get_organization_members_args_doc}
class const GetOrganizationMembersArgs({
  /// The name of the Pulumi organization.
  required final pulumi.Input<String> organizationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'organizationName': organizationName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
    );
  }
}
