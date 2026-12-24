// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_rego_metadata_filter.dart';

/// Result data returned by getZeroTrustCwsRegoMetadata.
class const GetZeroTrustCwsRegoMetadataResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,
  final String? createdAt,
  final String? data,
  final GetZeroTrustCwsRegoMetadataFilter? filter,

  /// ID of the rego metadata document to retrieve
  final String? id,

  /// Unique Rego import path in the form metadata.\n\n, with one alphanumeric or underscore segment. Reference it as data.\n\n.
  final String? importPath,

  /// Human-readable name; unique per account
  final String? name,

  /// ID of the rego metadata document to retrieve
  final String? regoMetadataId,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'data': ?data,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'importPath': ?importPath,
      'name': ?name,
      'regoMetadataId': ?regoMetadataId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      data: pulumi.decodeOptional(map['data'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCwsRegoMetadataFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importPath: pulumi.decodeOptional(map['importPath'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      regoMetadataId: pulumi.decodeOptional(
        map['regoMetadataId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
