// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getBandwidthSchedule.
class const GetBandwidthScheduleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The days of the week when this schedule is applicable.
  final List<String>? days,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// The object name.
  final String? name,

  /// The bandwidth rate in Mbps.
  final int? rateInMbps,

  /// The start time of the schedule in UTC.
  final String? start,

  /// The stop time of the schedule in UTC.
  final String? stop,

  /// Metadata pertaining to creation and last modification of BandwidthSchedule
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'days': ?days,
      'id': ?id,
      'name': ?name,
      'rateInMbps': ?rateInMbps,
      'start': ?start,
      'stop': ?stop,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      days: pulumi.decodeOptional(
        map['days'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rateInMbps: pulumi.decodeOptional(map['rateInMbps'], pulumi.decodeInt),
      start: pulumi.decodeOptional(map['start'], pulumi.decodeString),
      stop: pulumi.decodeOptional(map['stop'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
