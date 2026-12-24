// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_token_filter.dart';

/// Result data returned by getAiSearchToken.
class const GetAiSearchTokenResult({
  final String? accountId,
  final String? cfApiId,
  final String? createdAt,
  final String? createdBy,
  final bool? enabled,
  final GetAiSearchTokenFilter? filter,

  /// The ID of this resource.
  final String? id,
  final bool? legacy,
  final String? modifiedAt,
  final String? modifiedBy,
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'cfApiId': ?cfApiId,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'enabled': ?enabled,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'legacy': ?legacy,
      'modifiedAt': ?modifiedAt,
      'modifiedBy': ?modifiedBy,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      cfApiId: pulumi.decodeOptional(map['cfApiId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAiSearchTokenFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      legacy: pulumi.decodeOptional(map['legacy'], pulumi.decodeBool),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      modifiedBy: pulumi.decodeOptional(map['modifiedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
