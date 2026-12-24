// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'thing_group_metadata_root_to_parent_group.dart';

class const ThingGroupMetadata({
  final pulumi.Input<String?>? creationDate,

  /// The name of the parent Thing Group.
  final pulumi.Input<String?>? parentGroupName,
  final pulumi.Input<List<ThingGroupMetadataRootToParentGroup>?>?
  rootToParentGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationDate': ?creationDate,
      'parentGroupName': ?parentGroupName,
      'rootToParentGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThingGroupMetadataRootToParentGroup>,
            List<Map<String, dynamic>>
          >(
            rootToParentGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ThingGroupMetadataRootToParentGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      parentGroupName: pulumi.decodeOptionalInput(
        map['parentGroupName'],
        pulumi.decodeString,
      ),
      rootToParentGroups: pulumi.decodeOptionalInput(
        map['rootToParentGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ThingGroupMetadataRootToParentGroup.fromMap,
        ),
      ),
    );
  }
}
