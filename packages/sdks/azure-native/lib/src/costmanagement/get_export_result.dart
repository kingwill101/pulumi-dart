// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_definition_response.dart';
import 'export_delivery_info_response.dart';
import 'export_execution_list_result_response.dart';
import 'export_schedule_response.dart';
import 'system_assigned_service_identity_response.dart';

/// Result data returned by getExport.
class const GetExportResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Has the definition for the export.
  final ExportDefinitionResponse? definition,

  /// Has delivery information for the export.
  final ExportDeliveryInfoResponse? deliveryInfo,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final String? eTag,

  /// The format of the export being delivered. Currently only 'Csv' is supported.
  final String? format,

  /// Resource Id.
  final String? id,

  /// The managed identity associated with Export
  final SystemAssignedServiceIdentityResponse? identity,

  /// The location of the Export's managed identity. Only required when utilizing managed identity.
  final String? location,

  /// Resource name.
  final String? name,

  /// If the export has an active schedule, provides an estimate of the next run time.
  final String? nextRunTimeEstimate,

  /// If set to true, exported data will be partitioned by size and placed in a blob directory together with a manifest file. Note: this option is currently available only for Microsoft Customer Agreement commerce scopes.
  final bool? partitionData,

  /// If requested, has the most recent run history for the export.
  final ExportExecutionListResultResponse? runHistory,

  /// Has schedule information for the export.
  final ExportScheduleResponse? schedule,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'definition': ?definition?.toMap(),
      'deliveryInfo': ?deliveryInfo?.toMap(),
      'eTag': ?eTag,
      'format': ?format,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'nextRunTimeEstimate': ?nextRunTimeEstimate,
      'partitionData': ?partitionData,
      'runHistory': ?runHistory?.toMap(),
      'schedule': ?schedule?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      definition: pulumi.decodeNullableObject(
        map['definition'],
        ExportDefinitionResponse.fromMap,
      ),
      deliveryInfo: pulumi.decodeNullableObject(
        map['deliveryInfo'],
        ExportDeliveryInfoResponse.fromMap,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        SystemAssignedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextRunTimeEstimate: pulumi.decodeOptional(
        map['nextRunTimeEstimate'],
        pulumi.decodeString,
      ),
      partitionData: pulumi.decodeOptional(
        map['partitionData'],
        pulumi.decodeBool,
      ),
      runHistory: pulumi.decodeNullableObject(
        map['runHistory'],
        ExportExecutionListResultResponse.fromMap,
      ),
      schedule: pulumi.decodeNullableObject(
        map['schedule'],
        ExportScheduleResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
