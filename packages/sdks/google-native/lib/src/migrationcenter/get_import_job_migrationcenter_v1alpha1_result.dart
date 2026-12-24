// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_report_response_migrationcenter_v1alpha1.dart';
import 'gcspayload_info_response.dart';
import 'inline_payload_info_response.dart';
import 'validation_report_response_migrationcenter_v1alpha1.dart';

/// Result data returned by getImportJob.
class const GetImportJobMigrationcenterV1alpha1Result({
  /// Reference to a source.
  final String? assetSource,

  /// The timestamp when the import job was completed.
  final String? completeTime,

  /// The timestamp when the import job was created.
  final String? createTime,

  /// User-friendly display name. Maximum length is 63 characters.
  final String? displayName,

  /// The report with the results of running the import job.
  final ExecutionReportResponseMigrationcenterV1alpha1? executionReport,

  /// The payload is in Google Cloud Storage.
  final GCSPayloadInfoResponse? gcsPayload,

  /// The payload is included in the request, mainly used for small import jobs.
  final InlinePayloadInfoResponse? inlinePayload,

  /// Labels as key value pairs.
  final Map<String, String>? labels,

  /// The full name of the import job.
  final String? name,

  /// The state of the import job.
  final String? state,

  /// The timestamp when the import job was last updated.
  final String? updateTime,

  /// The report with the validation results of the import job.
  final ValidationReportResponseMigrationcenterV1alpha1? validationReport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetSource': ?assetSource,
      'completeTime': ?completeTime,
      'createTime': ?createTime,
      'displayName': ?displayName,
      'executionReport': ?executionReport?.toMap(),
      'gcsPayload': ?gcsPayload?.toMap(),
      'inlinePayload': ?inlinePayload?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'state': ?state,
      'updateTime': ?updateTime,
      'validationReport': ?validationReport?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetSource: pulumi.decodeOptional(
        map['assetSource'],
        pulumi.decodeString,
      ),
      completeTime: pulumi.decodeOptional(
        map['completeTime'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      executionReport: pulumi.decodeNullableObject(
        map['executionReport'],
        ExecutionReportResponseMigrationcenterV1alpha1.fromMap,
      ),
      gcsPayload: pulumi.decodeNullableObject(
        map['gcsPayload'],
        GCSPayloadInfoResponse.fromMap,
      ),
      inlinePayload: pulumi.decodeNullableObject(
        map['inlinePayload'],
        InlinePayloadInfoResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      validationReport: pulumi.decodeNullableObject(
        map['validationReport'],
        ValidationReportResponseMigrationcenterV1alpha1.fromMap,
      ),
    );
  }
}
