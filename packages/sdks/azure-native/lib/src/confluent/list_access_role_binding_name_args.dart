// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_confluent_list_access_role_binding_name_args_doc}
/// Arguments for listAccessRoleBindingName.
/// {@endtemplate}
/// {@macro pulumi_confluent_list_access_role_binding_name_args_doc}
class const ListAccessRoleBindingNameArgs({
  /// Organization resource name
  required final pulumi.Input<String> organizationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Search filters for the request
  final pulumi.Input<Map<String, String>?>? searchFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationName': organizationName,
      'resourceGroupName': resourceGroupName,
      'searchFilters': ?searchFilters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      searchFilters: pulumi.decodeOptionalInput(
        map['searchFilters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
