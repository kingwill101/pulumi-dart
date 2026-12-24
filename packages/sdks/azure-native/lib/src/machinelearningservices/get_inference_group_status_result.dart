// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'actual_capacity_info_response.dart';

/// Result data returned by getInferenceGroupStatus.
class GetInferenceGroupStatusResult {
  /// Gets or sets the actual capacity info for the group.
  final ActualCapacityInfoResponse? actualCapacityInfo;

  /// Gets or sets the actual number of endpoints in the group.
  final int? endpointCount;

  /// Gets or sets the request number of instances for the group.
  final int? requestedCapacity;

  /// Creates a new [GetInferenceGroupStatusResult].
  /// [actualCapacityInfo] Gets or sets the actual capacity info for the group.
  /// [endpointCount] Gets or sets the actual number of endpoints in the group.
  /// [requestedCapacity] Gets or sets the request number of instances for the group.
  new({this.actualCapacityInfo, int? endpointCount, int? requestedCapacity})
    : endpointCount = endpointCount ?? 0,
      requestedCapacity = requestedCapacity ?? 0;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualCapacityInfo': ?actualCapacityInfo?.toMap(),
      'endpointCount': ?endpointCount,
      'requestedCapacity': ?requestedCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualCapacityInfo: pulumi.decodeNullableObject(
        map['actualCapacityInfo'],
        ActualCapacityInfoResponse.fromMap,
      ),
      endpointCount: pulumi.decodeOptional(
        map['endpointCount'],
        pulumi.decodeInt,
      ),
      requestedCapacity: pulumi.decodeOptional(
        map['requestedCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
