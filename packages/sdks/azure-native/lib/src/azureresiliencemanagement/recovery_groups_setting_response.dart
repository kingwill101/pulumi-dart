// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_group_response.dart';

/// Settings for the recovery orchestration groups.
class const RecoveryGroupsSettingResponse({
  /// Additional recovery orchestration group settings.
  final pulumi.Input<List<RecoveryGroupResponse>?>? additionalGroups,

  /// The default recovery orchestration group setting. Every recovery orchestration plan has a default recovery orchestration group.
  required final pulumi.Input<RecoveryGroupResponse> defaultGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryGroupResponse>,
            List<Map<String, dynamic>>
          >(
            additionalGroups,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultGroup':
          pulumi.Input.mapInputValue<
            RecoveryGroupResponse,
            Map<String, dynamic>
          >(defaultGroup, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalGroups: pulumi.decodeOptionalInput(
        map['additionalGroups'],
        (value) =>
            pulumi.decodeObjectList(value, RecoveryGroupResponse.fromMap),
      ),
      defaultGroup: pulumi.decodeObjectInput(
        map['defaultGroup'],
        RecoveryGroupResponse.fromMap,
      ),
    );
  }
}
