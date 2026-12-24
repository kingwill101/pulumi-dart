// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The child information of a management group.
class const ManagementGroupChildInfoResponse({
  /// The list of children.
  final pulumi.Input<List<ManagementGroupChildInfoResponse>?>? children,

  /// The friendly name of the child resource.
  final pulumi.Input<String?>? displayName,

  /// The fully qualified ID for the child resource (management group or subscription).  For example, /providers/Microsoft.Management/managementGroups/0000000-0000-0000-0000-000000000000
  final pulumi.Input<String?>? id,

  /// The name of the child entity.
  final pulumi.Input<String?>? name,

  /// The fully qualified resource type which includes provider namespace (e.g. Microsoft.Management/managementGroups)
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'children':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementGroupChildInfoResponse>,
            List<Map<String, dynamic>>
          >(
            children,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementGroupChildInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      children: pulumi.decodeOptionalInput(
        map['children'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementGroupChildInfoResponse.fromMap,
        ),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
