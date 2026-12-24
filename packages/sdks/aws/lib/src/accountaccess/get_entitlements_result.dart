// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_entitlement.dart';
import 'get_entitlements_filter.dart';

/// Result data returned by getEntitlements.
class const GetEntitlementsResult({
  final String? applicationArn,

  /// List of matching Entitlements. See `entitlements` Block below.
  final List<GetEntitlementsEntitlement>? entitlements,
  final GetEntitlementsFilter? filter,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': ?applicationArn,
      'entitlements': ?switch (entitlements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEntitlementsEntitlement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filter': ?filter?.toMap(),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeOptional(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      entitlements: pulumi.decodeOptional(
        map['entitlements'],
        (value) =>
            pulumi.decodeObjectList(value, GetEntitlementsEntitlement.fromMap),
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetEntitlementsFilter.fromMap,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
