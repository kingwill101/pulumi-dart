// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'member_update_status_response.dart';
import 'update_status_response.dart';

/// The status of a UpdateGroup.
class const UpdateGroupStatusResponse({
  /// The list of member this UpdateGroup updates.
  required final pulumi.Input<List<MemberUpdateStatusResponse>> members,

  /// The name of the UpdateGroup.
  required final pulumi.Input<String> name,

  /// The status of the UpdateGroup.
  required final pulumi.Input<UpdateStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'members':
          pulumi.Input.mapInputValue<
            List<MemberUpdateStatusResponse>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  MemberUpdateStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'status':
          pulumi.Input.mapInputValue<
            UpdateStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      members: pulumi.decodeInput(
        map['members'],
        (value) =>
            pulumi.decodeObjectList(value, MemberUpdateStatusResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeObjectInput(
        map['status'],
        UpdateStatusResponse.fromMap,
      ),
    );
  }
}
