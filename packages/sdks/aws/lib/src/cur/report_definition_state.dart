// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ReportDefinition resources.
class const ReportDefinitionState({
  /// A list of additional artifacts. Valid values are: `REDSHIFT`, `QUICKSIGHT`, `ATHENA`. When ATHENA exists within additional_artifacts, no other artifact type can be declared and reportVersioning must be `OVERWRITE_REPORT`.
  final pulumi.Input<List<String>?>? additionalArtifacts,

  /// A list of schema elements. Valid values are: `RESOURCES`, `SPLIT_COST_ALLOCATION_DATA`, `MANUAL_DISCOUNT_COMPATIBILITY`.
  final pulumi.Input<List<String>?>? additionalSchemaElements,

  /// ARN specifying the cur report.
  final pulumi.Input<String?>? arn,

  /// Compression format for report. Valid values are: `GZIP`, `ZIP`, `Parquet`. If `Parquet` is used, then format must also be `Parquet`.
  final pulumi.Input<String?>? compression,

  /// Format for report. Valid values are: `textORcsv`, `Parquet`. If `Parquet` is used, then Compression must also be `Parquet`.
  final pulumi.Input<String?>? format,

  /// Set to true to update your reports after they have been finalized if AWS detects charges related to previous months.
  final pulumi.Input<bool?>? refreshClosedReports,

  /// Unique name for the report. Must start with a number/letter and is case sensitive. Limited to 256 characters.
  final pulumi.Input<String?>? reportName,

  /// Overwrite the previous version of each report or to deliver the report in addition to the previous versions. Valid values are: `CREATE_NEW_REPORT` and `OVERWRITE_REPORT`.
  final pulumi.Input<String?>? reportVersioning,

  /// Name of the existing S3 bucket to hold generated reports.
  final pulumi.Input<String?>? s3Bucket,

  /// Report path prefix. Limited to 256 characters. May be empty (`""`) but the resource can then not be modified via the AWS Console.
  final pulumi.Input<String?>? s3Prefix,

  /// Region of the existing S3 bucket to hold generated reports.
  final pulumi.Input<String?>? s3Region,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The frequency on which report data are measured and displayed.  Valid values are: `DAILY`, `HOURLY`, `MONTHLY`.
  final pulumi.Input<String?>? timeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalArtifacts': ?additionalArtifacts,
      'additionalSchemaElements': ?additionalSchemaElements,
      'arn': ?arn,
      'compression': ?compression,
      'format': ?format,
      'refreshClosedReports': ?refreshClosedReports,
      'reportName': ?reportName,
      'reportVersioning': ?reportVersioning,
      's3Bucket': ?s3Bucket,
      's3Prefix': ?s3Prefix,
      's3Region': ?s3Region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeUnit': ?timeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalArtifacts: pulumi.decodeOptionalInput(
        map['additionalArtifacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      additionalSchemaElements: pulumi.decodeOptionalInput(
        map['additionalSchemaElements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      refreshClosedReports: pulumi.decodeOptionalInput(
        map['refreshClosedReports'],
        pulumi.decodeBool,
      ),
      reportName: pulumi.decodeOptionalInput(
        map['reportName'],
        pulumi.decodeString,
      ),
      reportVersioning: pulumi.decodeOptionalInput(
        map['reportVersioning'],
        pulumi.decodeString,
      ),
      s3Bucket: pulumi.decodeOptionalInput(
        map['s3Bucket'],
        pulumi.decodeString,
      ),
      s3Prefix: pulumi.decodeOptionalInput(
        map['s3Prefix'],
        pulumi.decodeString,
      ),
      s3Region: pulumi.decodeOptionalInput(
        map['s3Region'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeUnit: pulumi.decodeOptionalInput(
        map['timeUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
