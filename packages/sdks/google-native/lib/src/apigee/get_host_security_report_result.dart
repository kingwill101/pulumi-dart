// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_security_report_metadata_response.dart';
import 'google_cloud_apigee_v1_security_report_result_metadata_response.dart';

/// Result data returned by getHostSecurityReport.
class const GetHostSecurityReportResult({
  /// Creation time of the query.
  final String? created,

  /// Display Name specified by the user.
  final String? displayName,

  /// Hostname is available only when query is executed at host level.
  final String? envgroupHostname,

  /// Error is set when query fails.
  final String? error,

  /// ExecutionTime is available only after the query is completed.
  final String? executionTime,

  /// Contains information like metrics, dimenstions etc of the Security Report.
  final GoogleCloudApigeeV1SecurityReportMetadataResponse? queryParams,

  /// Report Definition ID.
  final String? reportDefinitionId,

  /// Result is available only after the query is completed.
  final GoogleCloudApigeeV1SecurityReportResultMetadataResponse? result,

  /// ResultFileSize is available only after the query is completed.
  final String? resultFileSize,

  /// ResultRows is available only after the query is completed.
  final String? resultRows,

  /// Self link of the query. Example: `/organizations/myorg/environments/myenv/securityReports/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd` or following format if query is running at host level: `/organizations/myorg/hostSecurityReports/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd`
  final String? self,

  /// Query state could be "enqueued", "running", "completed", "expired" and "failed".
  final String? state,

  /// Last updated timestamp for the query.
  final String? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'displayName': ?displayName,
      'envgroupHostname': ?envgroupHostname,
      'error': ?error,
      'executionTime': ?executionTime,
      'queryParams': ?queryParams?.toMap(),
      'reportDefinitionId': ?reportDefinitionId,
      'result': ?result?.toMap(),
      'resultFileSize': ?resultFileSize,
      'resultRows': ?resultRows,
      'self': ?self,
      'state': ?state,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      envgroupHostname: pulumi.decodeOptional(
        map['envgroupHostname'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptional(map['error'], pulumi.decodeString),
      executionTime: pulumi.decodeOptional(
        map['executionTime'],
        pulumi.decodeString,
      ),
      queryParams: pulumi.decodeNullableObject(
        map['queryParams'],
        GoogleCloudApigeeV1SecurityReportMetadataResponse.fromMap,
      ),
      reportDefinitionId: pulumi.decodeOptional(
        map['reportDefinitionId'],
        pulumi.decodeString,
      ),
      result: pulumi.decodeNullableObject(
        map['result'],
        GoogleCloudApigeeV1SecurityReportResultMetadataResponse.fromMap,
      ),
      resultFileSize: pulumi.decodeOptional(
        map['resultFileSize'],
        pulumi.decodeString,
      ),
      resultRows: pulumi.decodeOptional(map['resultRows'], pulumi.decodeString),
      self: pulumi.decodeOptional(map['self'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
    );
  }
}
