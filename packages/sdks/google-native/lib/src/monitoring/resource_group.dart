// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_group_resource_type.dart';

/// The resource submessage for group checks. It can be used instead of a monitored resource, when multiple resources are being monitored.
class const ResourceGroup({
  /// The group of resources being monitored. Should be only the [GROUP_ID], and not the full-path projects/[PROJECT_ID_OR_NUMBER]/groups/[GROUP_ID].
  final pulumi.Input<String?>? groupId,

  /// The resource type of the group members.
  final pulumi.Input<ResourceGroupResourceType?>? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': ?groupId,
      'resourceType':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceGroupResourceType,
            String
          >(resourceType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      resourceType: pulumi.decodeEnumOptionalInput(
        map['resourceType'],
        ResourceGroupResourceType.fromValue,
      ),
    );
  }
}
