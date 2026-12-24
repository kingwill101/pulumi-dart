// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupMember resources.
class const GroupMemberState({
  /// The object ID of the group you want to add the member to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? groupObjectId,

  /// The object ID of the principal you want to add as a member to the group. Supported object types are Users, Groups or Service Principals. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? memberObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupObjectId': ?groupObjectId,
      'memberObjectId': ?memberObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupObjectId: pulumi.decodeOptionalInput(
        map['groupObjectId'],
        pulumi.decodeString,
      ),
      memberObjectId: pulumi.decodeOptionalInput(
        map['memberObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
