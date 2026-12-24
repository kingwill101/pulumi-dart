// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_workload_find_one_by.dart';

/// Result data returned by getZeroTrustCwsWorkload.
class const GetZeroTrustCwsWorkloadResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,
  final String? createdAt,

  /// Optional free-form description.
  final String? description,

  /// Filter expression selecting the requests this workload matches. Maximum 4096 UTF-8 bytes.
  final String? filter,
  final GetZeroTrustCwsWorkloadFindOneBy? findOneBy,

  /// ID of the workload to retrieve
  final String? id,

  /// Human-readable handle; unique per account.
  final String? name,

  /// Tags attached to this workload
  final Map<String, String>? tags,
  final String? updatedAt,

  /// ID of the workload to retrieve
  final String? workloadId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'filter': ?filter,
      'findOneBy': ?findOneBy?.toMap(),
      'id': ?id,
      'name': ?name,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
      'workloadId': ?workloadId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      findOneBy: pulumi.decodeNullableObject(
        map['findOneBy'],
        GetZeroTrustCwsWorkloadFindOneBy.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      workloadId: pulumi.decodeOptional(map['workloadId'], pulumi.decodeString),
    );
  }
}
