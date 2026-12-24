// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReportDefinition.
class const GetReportDefinitionResult({
  /// A list of additional artifacts.
  final List<String>? additionalArtifacts,

  /// A list of schema elements.
  final List<String>? additionalSchemaElements,

  /// Preferred format for report.
  final String? compression,

  /// Preferred compression format for report.
  final String? format,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// If true reports are updated after they have been finalized.
  final bool? refreshClosedReports,
  final String? reportName,

  /// Overwrite the previous version of each report or to deliver the report in addition to the previous versions.
  final String? reportVersioning,

  /// Name of customer S3 bucket.
  final String? s3Bucket,

  /// Preferred report path prefix.
  final String? s3Prefix,

  /// Region of customer S3 bucket.
  final String? s3Region,

  /// Map of key-value pairs assigned to the resource.
  final Map<String, String>? tags,

  /// Frequency on which report data are measured and displayed.
  final String? timeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalArtifacts': ?additionalArtifacts,
      'additionalSchemaElements': ?additionalSchemaElements,
      'compression': ?compression,
      'format': ?format,
      'id': ?id,
      'refreshClosedReports': ?refreshClosedReports,
      'reportName': ?reportName,
      'reportVersioning': ?reportVersioning,
      's3Bucket': ?s3Bucket,
      's3Prefix': ?s3Prefix,
      's3Region': ?s3Region,
      'tags': ?tags,
      'timeUnit': ?timeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalArtifacts: pulumi.decodeOptional(
        map['additionalArtifacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      additionalSchemaElements: pulumi.decodeOptional(
        map['additionalSchemaElements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      compression: pulumi.decodeOptional(
        map['compression'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      refreshClosedReports: pulumi.decodeOptional(
        map['refreshClosedReports'],
        pulumi.decodeBool,
      ),
      reportName: pulumi.decodeOptional(map['reportName'], pulumi.decodeString),
      reportVersioning: pulumi.decodeOptional(
        map['reportVersioning'],
        pulumi.decodeString,
      ),
      s3Bucket: pulumi.decodeOptional(map['s3Bucket'], pulumi.decodeString),
      s3Prefix: pulumi.decodeOptional(map['s3Prefix'], pulumi.decodeString),
      s3Region: pulumi.decodeOptional(map['s3Region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeUnit: pulumi.decodeOptional(map['timeUnit'], pulumi.decodeString),
    );
  }
}
