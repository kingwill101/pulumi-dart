// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regions_region.dart';

/// Result data returned by getRegions.
class const GetRegionsResult({
  final String? accountId,
  final List<String>? regionOptStatusContains,

  /// The regions for a given account
  final List<GetRegionsRegion>? regions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'regionOptStatusContains': ?regionOptStatusContains,
      'regions': ?switch (regions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRegionsRegion, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      regionOptStatusContains: pulumi.decodeOptional(
        map['regionOptStatusContains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeObjectList(value, GetRegionsRegion.fromMap),
      ),
    );
  }
}
