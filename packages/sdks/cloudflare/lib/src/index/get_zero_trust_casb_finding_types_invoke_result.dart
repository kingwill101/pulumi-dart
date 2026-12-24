// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_finding_types_result.dart';

/// Result data returned by getZeroTrustCasbFindingTypes.
class const GetZeroTrustCasbFindingTypesInvokeResult({
  final String? accountId,

  /// Sort direction for the primary field. Defaults to 'desc'.
  /// Ties are resolved by case-insensitive name, then ID, both ascending regardless of direction.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Return only finding types updated at or before this RFC 3339 timestamp (inclusive).
  final String? maxUpdatedAt,

  /// Return only finding types updated at or after this RFC 3339 timestamp (inclusive).
  final String? minUpdatedAt,

  /// Field to sort by (case-insensitive). Defaults to 'created'.
  /// Name and vendor sorting is case-insensitive; vendor uses friendly provider names.
  /// Ascending order: type Content then Posture; origin custom then system;
  /// severity Low, Medium, High, Critical.
  /// Available values: "created", "updated", "matchCount", "name", "vendor", "type", "origin", "severity".
  final String? order,

  /// Filter finding types by origin. Supports multiple comma-separated, case-insensitive values.
  final List<String>? origins,

  /// When true, return only quarantined finding types; when false, return only non-quarantined finding types. Omit to return both.
  final bool? quarantined,

  /// The items returned by the data source
  final List<GetZeroTrustCasbFindingTypesResult>? results,

  /// Filter finding types by name or ID (case-insensitive substring match).
  final String? search,

  /// Filter finding types by severity. Supports multiple comma-separated, case-insensitive values.
  final List<String>? severities,

  /// Filter finding types by category type. Supports multiple comma-separated, case-insensitive values.
  final List<String>? types,

  /// Filter finding types by vendor. Supports multiple comma-separated values. Each value may be either the vendor enum (GOOGLE_WORKSPACE) or the friendly name returned by the read routes (Google Workspace).
  final List<String>? vendors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'maxUpdatedAt': ?maxUpdatedAt,
      'minUpdatedAt': ?minUpdatedAt,
      'order': ?order,
      'origins': ?origins,
      'quarantined': ?quarantined,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCasbFindingTypesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
      'severities': ?severities,
      'types': ?types,
      'vendors': ?vendors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      maxUpdatedAt: pulumi.decodeOptional(
        map['maxUpdatedAt'],
        pulumi.decodeString,
      ),
      minUpdatedAt: pulumi.decodeOptional(
        map['minUpdatedAt'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      origins: pulumi.decodeOptional(
        map['origins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      quarantined: pulumi.decodeOptional(map['quarantined'], pulumi.decodeBool),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCasbFindingTypesResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
      severities: pulumi.decodeOptional(
        map['severities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      types: pulumi.decodeOptional(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vendors: pulumi.decodeOptional(
        map['vendors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
