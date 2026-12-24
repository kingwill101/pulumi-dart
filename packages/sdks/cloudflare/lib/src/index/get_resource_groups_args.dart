// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_resource_groups_get_resource_groups_args_doc}
/// Arguments for getResourceGroups.
/// {@endtemplate}
/// {@macro pulumi_index_get_resource_groups_get_resource_groups_args_doc}
class const GetResourceGroupsArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// ID of the resource group to be fetched.
  final pulumi.Input<String?>? id,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Name of the resource group to be fetched.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'maxItems': ?maxItems,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
