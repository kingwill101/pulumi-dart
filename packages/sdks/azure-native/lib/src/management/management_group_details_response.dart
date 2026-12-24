// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_group_path_element_response.dart';
import 'parent_group_info_response.dart';

/// The details of a management group.
class const ManagementGroupDetailsResponse({
  /// The ancestors of the management group.
  final pulumi.Input<List<String>?>? managementGroupAncestors,

  /// The ancestors of the management group displayed in reversed order, from immediate parent to the root.
  final pulumi.Input<List<ManagementGroupPathElementResponse>?>?
  managementGroupAncestorsChain,

  /// (Optional) The ID of the parent management group.
  final pulumi.Input<ParentGroupInfoResponse?>? parent,

  /// The path from the root to the current group.
  final pulumi.Input<List<ManagementGroupPathElementResponse>?>? path,

  /// The identity of the principal or process that updated the object.
  final pulumi.Input<String?>? updatedBy,

  /// The date and time when this object was last updated.
  final pulumi.Input<String?>? updatedTime,

  /// The version number of the object.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupAncestors': ?managementGroupAncestors,
      'managementGroupAncestorsChain':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementGroupPathElementResponse>,
            List<Map<String, dynamic>>
          >(
            managementGroupAncestorsChain,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementGroupPathElementResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parent':
          ?pulumi.Input.mapOptionalInputValue<
            ParentGroupInfoResponse,
            Map<String, dynamic>
          >(parent, (value) => value.toMap()),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementGroupPathElementResponse>,
            List<Map<String, dynamic>>
          >(
            path,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementGroupPathElementResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedBy': ?updatedBy,
      'updatedTime': ?updatedTime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupAncestors: pulumi.decodeOptionalInput(
        map['managementGroupAncestors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      managementGroupAncestorsChain: pulumi.decodeOptionalInput(
        map['managementGroupAncestorsChain'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementGroupPathElementResponse.fromMap,
        ),
      ),
      parent: pulumi.decodeOptionalObjectInput(
        map['parent'],
        ParentGroupInfoResponse.fromMap,
      ),
      path: pulumi.decodeOptionalInput(
        map['path'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementGroupPathElementResponse.fromMap,
        ),
      ),
      updatedBy: pulumi.decodeOptionalInput(
        map['updatedBy'],
        pulumi.decodeString,
      ),
      updatedTime: pulumi.decodeOptionalInput(
        map['updatedTime'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
