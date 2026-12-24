// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_group.dart';

/// Settings for the recovery orchestration groups.
class const RecoveryGroupsSetting({
  /// Additional recovery orchestration group settings.
  final pulumi.Input<List<RecoveryGroup>?>? additionalGroups,

  /// The default recovery orchestration group setting. Every recovery orchestration plan has a default recovery orchestration group.
  required final pulumi.Input<RecoveryGroup> defaultGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryGroup>,
            List<Map<String, dynamic>>
          >(
            additionalGroups,
            (value) =>
                pulumi.Input.encodeList<RecoveryGroup, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultGroup':
          pulumi.Input.mapInputValue<RecoveryGroup, Map<String, dynamic>>(
            defaultGroup,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalGroups: pulumi.decodeOptionalInput(
        map['additionalGroups'],
        (value) => pulumi.decodeObjectList(value, RecoveryGroup.fromMap),
      ),
      defaultGroup: pulumi.decodeObjectInput(
        map['defaultGroup'],
        RecoveryGroup.fromMap,
      ),
    );
  }
}
