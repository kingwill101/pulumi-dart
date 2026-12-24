// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_response_migrationcenter_v1alpha1.dart';

/// Result data returned by getReport.
class const GetReportMigrationcenterV1alpha1Result({
  /// Creation timestamp.
  final String? createTime,

  /// Free-text description.
  final String? description,

  /// User-friendly display name. Maximum length is 63 characters.
  final String? displayName,

  /// Name of resource.
  final String? name,

  /// Report creation state.
  final String? state,

  /// Summary view of the Report.
  final ReportSummaryResponseMigrationcenterV1alpha1? summary,

  /// Report type.
  final String? type,

  /// Last update timestamp.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'state': ?state,
      'summary': ?summary?.toMap(),
      'type': ?type,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      summary: pulumi.decodeNullableObject(
        map['summary'],
        ReportSummaryResponseMigrationcenterV1alpha1.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
