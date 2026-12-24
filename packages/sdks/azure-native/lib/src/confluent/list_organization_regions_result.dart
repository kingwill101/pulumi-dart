// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_record_response.dart';

/// Result data returned by listOrganizationRegions.
class const ListOrganizationRegionsResult({
  /// List of regions supported by confluent
  final List<RegionRecordResponse>? data,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?switch (data) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RegionRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptional(
        map['data'],
        (value) => pulumi.decodeObjectList(value, RegionRecordResponse.fromMap),
      ),
    );
  }
}
