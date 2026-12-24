// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'get_dependency_view_for_all_machines_result_properties_response.dart';

/// Result data returned by getMapDependencyViewForAllMachines.
class const GetMapDependencyViewForAllMachinesResult({
  /// The end time of the operation.
  final String? endTime,

  /// Contains error details if status is Failed/Canceled.
  final ErrorDetailResponse? error,

  /// The status URL of the asynchronous operation.
  final String? id,

  /// The resource name of the operation status. It must match the last segment of 'id' field.
  final String? name,

  /// Properties for export dependencies. These should only be set if the status is Succeeded.
  final GetDependencyViewForAllMachinesResultPropertiesResponse? properties,

  /// The start time of the operation.
  final String? startTime,

  /// The overall arm status of the operation. It has one of the terminal states - Succeeded/Failed/Canceled.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'startTime': ?startTime,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        GetDependencyViewForAllMachinesResultPropertiesResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
