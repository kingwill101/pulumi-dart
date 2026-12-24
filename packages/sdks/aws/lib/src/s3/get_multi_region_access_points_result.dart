// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_multi_region_access_points_access_point.dart';

/// Result data returned by getMultiRegionAccessPoints.
class const GetMultiRegionAccessPointsResult({
  /// List of multi-region access points. See `accessPoints` below.
  final List<GetMultiRegionAccessPointsAccessPoint>? accessPoints,
  final String? accountId,

  /// Name of the Region.
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPoints': ?switch (accessPoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMultiRegionAccessPointsAccessPoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'accountId': ?accountId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPoints: pulumi.decodeOptional(
        map['accessPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMultiRegionAccessPointsAccessPoint.fromMap,
        ),
      ),
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
