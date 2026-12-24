// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_dynamic_scope_filter_tag.dart';

class const AssignmentDynamicScopeFilter({
  /// Specifies a list of locations to scope the query to.
  final pulumi.Input<List<String>?>? locations,

  /// Specifies a list of allowed operating systems. Possible values are `Linux` and `Windows`.
  final pulumi.Input<List<String>?>? osTypes,

  /// Specifies a list of allowed resource groups.
  final pulumi.Input<List<String>?>? resourceGroups,

  /// Specifies a list of allowed resources. Possible values are `Microsoft.Compute/virtualMachines` and `Microsoft.HybridCompute/machines`.
  final pulumi.Input<List<String>?>? resourceTypes,

  /// Filter VMs by `Any` or `All` specified tags. Defaults to `Any`.
  final pulumi.Input<String?>? tagFilter,

  /// One or more `tags` blocks as defined below.
  final pulumi.Input<List<AssignmentDynamicScopeFilterTag>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'osTypes': ?osTypes,
      'resourceGroups': ?resourceGroups,
      'resourceTypes': ?resourceTypes,
      'tagFilter': ?tagFilter,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssignmentDynamicScopeFilterTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  AssignmentDynamicScopeFilterTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osTypes: pulumi.decodeOptionalInput(
        map['osTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroups: pulumi.decodeOptionalInput(
        map['resourceGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagFilter: pulumi.decodeOptionalInput(
        map['tagFilter'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          AssignmentDynamicScopeFilterTag.fromMap,
        ),
      ),
    );
  }
}
