// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_rego_module_filter.dart';

/// Result data returned by getZeroTrustCwsRegoModule.
class const GetZeroTrustCwsRegoModuleResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,
  final String? createdAt,
  final GetZeroTrustCwsRegoModuleFilter? filter,

  /// ID of the Rego module to retrieve
  final String? id,

  /// Human-readable name; unique per account
  final String? name,

  /// Dotted path derived from rego_source. Begins with lib. and is unique per account.
  final String? packagePath,

  /// ID of the Rego module to retrieve
  final String? regoModuleId,

  /// Library Rego source with a package beginning with "lib." Maximum 16384 UTF-8 bytes.
  final String? regoSource,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'name': ?name,
      'packagePath': ?packagePath,
      'regoModuleId': ?regoModuleId,
      'regoSource': ?regoSource,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCwsRegoModuleFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packagePath: pulumi.decodeOptional(
        map['packagePath'],
        pulumi.decodeString,
      ),
      regoModuleId: pulumi.decodeOptional(
        map['regoModuleId'],
        pulumi.decodeString,
      ),
      regoSource: pulumi.decodeOptional(map['regoSource'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
