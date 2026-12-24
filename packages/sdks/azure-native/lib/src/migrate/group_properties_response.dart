// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of group resource.
class const GroupPropertiesResponse({
  /// If the assessments are in running state.
  required final pulumi.Input<bool> areAssessmentsRunning,

  /// List of References to Assessments created on this group.
  required final pulumi.Input<List<String>> assessments,

  /// Time when this group was created. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> createdTimestamp,

  /// Whether the group has been created and is valid.
  required final pulumi.Input<String> groupStatus,

  /// The type of group.
  final pulumi.Input<String?>? groupType,

  /// Number of machines part of this group.
  required final pulumi.Input<int> machineCount,

  /// Time when this group was last updated. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'areAssessmentsRunning': areAssessmentsRunning,
      'assessments': assessments,
      'createdTimestamp': createdTimestamp,
      'groupStatus': groupStatus,
      'groupType': ?groupType,
      'machineCount': machineCount,
      'updatedTimestamp': updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      areAssessmentsRunning: pulumi.decodeInput(
        map['areAssessmentsRunning'],
        pulumi.decodeBool,
      ),
      assessments: pulumi.decodeInput(
        map['assessments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdTimestamp: pulumi.decodeInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      groupStatus: pulumi.decodeInput(map['groupStatus'], pulumi.decodeString),
      groupType: pulumi.decodeOptionalInput(
        map['groupType'],
        pulumi.decodeString,
      ),
      machineCount: pulumi.decodeInput(map['machineCount'], pulumi.decodeInt),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
