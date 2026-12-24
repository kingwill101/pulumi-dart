// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_definition_response.dart';
import 'report_delivery_info_response.dart';
import 'report_schedule_response.dart';

/// Result data returned by getReportByResourceGroupName.
class const GetReportByResourceGroupNameResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Has definition for the report.
  final ReportDefinitionResponse? definition,

  /// Has delivery information for the report.
  final ReportDeliveryInfoResponse? deliveryInfo,

  /// The format of the report being delivered.
  final String? format,

  /// Resource Id.
  final String? id,

  /// Resource name.
  final String? name,

  /// Has schedule information for the report.
  final ReportScheduleResponse? schedule,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'definition': ?definition?.toMap(),
      'deliveryInfo': ?deliveryInfo?.toMap(),
      'format': ?format,
      'id': ?id,
      'name': ?name,
      'schedule': ?schedule?.toMap(),
      'tags': ?tags,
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
        ReportDefinitionResponse.fromMap,
      ),
      deliveryInfo: pulumi.decodeNullableObject(
        map['deliveryInfo'],
        ReportDeliveryInfoResponse.fromMap,
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeNullableObject(
        map['schedule'],
        ReportScheduleResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
