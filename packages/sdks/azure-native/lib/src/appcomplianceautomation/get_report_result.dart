// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert_sync_record_response.dart';
import 'report_compliance_status_response.dart';
import 'resource_metadata_response.dart';
import 'storage_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getReport.
class const GetReportResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of synchronized certification records.
  final List<CertSyncRecordResponse>? certRecords,

  /// Report compliance status.
  final ReportComplianceStatusResponse? complianceStatus,

  /// List of report error codes.
  final List<String>? errors,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Report last collection trigger time.
  final String? lastTriggerTime,

  /// The name of the resource
  final String? name,

  /// Report next collection trigger time.
  final String? nextTriggerTime,

  /// A list of comma-separated offerGuids indicates a series of offerGuids that map to the report. For example, "00000000-0000-0000-0000-000000000001,00000000-0000-0000-0000-000000000002" and "00000000-0000-0000-0000-000000000003".
  final String? offerGuid,

  /// Azure lifecycle management
  final String? provisioningState,

  /// List of resource data.
  final List<ResourceMetadataResponse>? resources,

  /// Report status.
  final String? status,

  /// The information of 'bring your own storage' binding to the report
  final StorageInfoResponse? storageInfo,

  /// List of subscription Ids.
  final List<String>? subscriptions,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Report's tenant id.
  final String? tenantId,

  /// Report collection trigger time's time zone, the available list can be obtained by executing "Get-TimeZone -ListAvailable" in PowerShell.
  /// An example of valid timezone id is "Pacific Standard Time".
  final String? timeZone,

  /// Report collection trigger time.
  final String? triggerTime,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'certRecords': ?switch (certRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CertSyncRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'complianceStatus': ?complianceStatus?.toMap(),
      'errors': ?errors,
      'id': ?id,
      'lastTriggerTime': ?lastTriggerTime,
      'name': ?name,
      'nextTriggerTime': ?nextTriggerTime,
      'offerGuid': ?offerGuid,
      'provisioningState': ?provisioningState,
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceMetadataResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'storageInfo': ?storageInfo?.toMap(),
      'subscriptions': ?subscriptions,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'timeZone': ?timeZone,
      'triggerTime': ?triggerTime,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      certRecords: pulumi.decodeOptional(
        map['certRecords'],
        (value) =>
            pulumi.decodeObjectList(value, CertSyncRecordResponse.fromMap),
      ),
      complianceStatus: pulumi.decodeNullableObject(
        map['complianceStatus'],
        ReportComplianceStatusResponse.fromMap,
      ),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastTriggerTime: pulumi.decodeOptional(
        map['lastTriggerTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextTriggerTime: pulumi.decodeOptional(
        map['nextTriggerTime'],
        pulumi.decodeString,
      ),
      offerGuid: pulumi.decodeOptional(map['offerGuid'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceMetadataResponse.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storageInfo: pulumi.decodeNullableObject(
        map['storageInfo'],
        StorageInfoResponse.fromMap,
      ),
      subscriptions: pulumi.decodeOptional(
        map['subscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      triggerTime: pulumi.decodeOptional(
        map['triggerTime'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
