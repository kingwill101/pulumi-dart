// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_connectors_result.dart';

/// Result data returned by getMagicTransitConnectors.
class const GetMagicTransitConnectorsInvokeResult({
  final String? accountId,

  /// Filter connectors by device type.
  /// Available values: "MANAGED", "LICENSED".
  final String? deviceType,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetMagicTransitConnectorsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'deviceType': ?deviceType,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMagicTransitConnectorsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      deviceType: pulumi.decodeOptional(map['deviceType'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMagicTransitConnectorsResult.fromMap,
        ),
      ),
    );
  }
}
