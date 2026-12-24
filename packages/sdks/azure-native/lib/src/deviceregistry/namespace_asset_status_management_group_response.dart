// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_asset_status_management_action_response.dart';

/// Defines the asset status management group properties.
class const NamespaceAssetStatusManagementGroupResponse({
  /// Array of action statuses that describe the status of each action.
  required final pulumi.Input<
    List<NamespaceAssetStatusManagementActionResponse>
  >
  actions,

  /// The name of the management group. Must be unique within the status.managementGroups array. This name is used to correlate between the spec and status event information.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<NamespaceAssetStatusManagementActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceAssetStatusManagementActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceAssetStatusManagementActionResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
