// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_points_access_point.dart';

/// Result data returned by getAccessPoints.
class const GetAccessPointsResult({
  /// List of access points matching the search criteria. See `accessPoints` below.
  final List<GetAccessPointsAccessPoint>? accessPoints,
  final String? accountId,

  /// Name of the bucket associated with the access point.
  final String? bucket,

  /// Unique identifier for the data source of the access point.
  final String? dataSourceId,

  /// Type of the data source that the access point is attached to.
  final String? dataSourceType,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPoints': ?switch (accessPoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccessPointsAccessPoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'accountId': ?accountId,
      'bucket': ?bucket,
      'dataSourceId': ?dataSourceId,
      'dataSourceType': ?dataSourceType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPoints: pulumi.decodeOptional(
        map['accessPoints'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccessPointsAccessPoint.fromMap),
      ),
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      dataSourceId: pulumi.decodeOptional(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      dataSourceType: pulumi.decodeOptional(
        map['dataSourceType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
