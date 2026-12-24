// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zones_account.dart';
import 'get_zones_result.dart';

/// Result data returned by getZones.
class const GetZonesInvokeResult({
  final GetZonesAccount? account,
  final String? direction,
  final String? match,
  final int? maxItems,
  final String? name,
  final String? order,
  final List<GetZonesResult>? results,
  final String? status,
  final List<String>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': ?account?.toMap(),
      'direction': ?direction,
      'match': ?match,
      'maxItems': ?maxItems,
      'name': ?name,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetZonesResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'status': ?status,
      'types': ?types,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeNullableObject(
        map['account'],
        GetZonesAccount.fromMap,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      match: pulumi.decodeOptional(map['match'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetZonesResult.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      types: pulumi.decodeOptional(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
