// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_config_group_preference_set_assignment_response_migrationcenter_v1alpha1.dart';

/// Result data returned by getReportConfig.
class const GetReportConfigMigrationcenterV1alpha1Result({
  /// The timestamp when the resource was created.
  final String? createTime,

  /// Free-text description.
  final String? description,

  /// User-friendly display name. Maximum length is 63 characters.
  final String? displayName,

  /// Collection of combinations of groups and preference sets.
  final List<
    ReportConfigGroupPreferenceSetAssignmentResponseMigrationcenterV1alpha1
  >?
  groupPreferencesetAssignments,

  /// Name of resource.
  final String? name,

  /// The timestamp when the resource was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'groupPreferencesetAssignments': ?switch (groupPreferencesetAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ReportConfigGroupPreferenceSetAssignmentResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      groupPreferencesetAssignments: pulumi.decodeOptional(
        map['groupPreferencesetAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportConfigGroupPreferenceSetAssignmentResponseMigrationcenterV1alpha1
              .fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
