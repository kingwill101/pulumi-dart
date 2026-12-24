// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_members_item_response.dart';

/// The network configuration group resource
class const ConfigurationGroupResponse({
  /// Network group conditional filter.
  final pulumi.Input<String?>? conditionalMembership,

  /// A description of the network group.
  final pulumi.Input<String?>? description,

  /// A friendly name for the network group.
  final pulumi.Input<String?>? displayName,

  /// Group members of network group.
  final pulumi.Input<List<GroupMembersItemResponse>?>? groupMembers,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Group member type.
  final pulumi.Input<String?>? memberType,

  /// The provisioning state of the scope assignment resource.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalMembership': ?conditionalMembership,
      'description': ?description,
      'displayName': ?displayName,
      'groupMembers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupMembersItemResponse>,
            List<Map<String, dynamic>>
          >(
            groupMembers,
            (value) =>
                pulumi.Input.encodeList<
                  GroupMembersItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'memberType': ?memberType,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalMembership: pulumi.decodeOptionalInput(
        map['conditionalMembership'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      groupMembers: pulumi.decodeOptionalInput(
        map['groupMembers'],
        (value) =>
            pulumi.decodeObjectList(value, GroupMembersItemResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      memberType: pulumi.decodeOptionalInput(
        map['memberType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
