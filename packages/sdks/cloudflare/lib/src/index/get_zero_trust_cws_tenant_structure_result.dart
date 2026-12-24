// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_tenant_structure_filter.dart';

/// Result data returned by getZeroTrustCwsTenantStructure.
class const GetZeroTrustCwsTenantStructureResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,

  /// Platform this structure models. Immutable after creation; determines valid node kinds and identifier formats.
  /// Available values: "aws", "cloudflare".
  final String? application,
  final String? createdAt,
  final GetZeroTrustCwsTenantStructureFilter? filter,

  /// ID of the tenant structure to retrieve
  final String? id,

  /// Optional unique Rego mount path in the form tenant.\n\n.\n\n. The application segment must match application; omitted when unmounted.
  final String? importPath,

  /// Human-readable name; unique per account
  final String? name,

  /// ID of the tenant structure to retrieve
  final String? structureId,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'application': ?application,
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'importPath': ?importPath,
      'name': ?name,
      'structureId': ?structureId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      application: pulumi.decodeOptional(
        map['application'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCwsTenantStructureFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importPath: pulumi.decodeOptional(map['importPath'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      structureId: pulumi.decodeOptional(
        map['structureId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
