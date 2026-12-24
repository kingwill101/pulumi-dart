// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_infrastructure_target_filter.dart';
import 'get_zero_trust_access_infrastructure_target_ip.dart';

/// Result data returned by getZeroTrustAccessInfrastructureTarget.
class const GetZeroTrustAccessInfrastructureTargetResult({
  /// Account identifier
  final String? accountId,

  /// Date and time at which the target was created
  final String? createdAt,
  final GetZeroTrustAccessInfrastructureTargetFilter? filter,

  /// A non-unique field that refers to a target
  final String? hostname,

  /// Target identifier
  final String? id,

  /// The IPv4/IPv6 address that identifies where to reach a target
  final GetZeroTrustAccessInfrastructureTargetIp? ip,

  /// Date and time at which the target was modified
  final String? modifiedAt,

  /// Tags assigned to the target. Empty when no tags are assigned.
  final Map<String, String>? tags,

  /// Target identifier
  final String? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'hostname': ?hostname,
      'id': ?id,
      'ip': ?ip?.toMap(),
      'modifiedAt': ?modifiedAt,
      'tags': ?tags,
      'targetId': ?targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustAccessInfrastructureTargetFilter.fromMap,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ip: pulumi.decodeNullableObject(
        map['ip'],
        GetZeroTrustAccessInfrastructureTargetIp.fromMap,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetId: pulumi.decodeOptional(map['targetId'], pulumi.decodeString),
    );
  }
}
