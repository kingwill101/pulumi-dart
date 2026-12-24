// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_moq_relay_config.dart';
import 'get_moq_relay_filter.dart';

/// Result data returned by getMoqRelay.
class const GetMoqRelayResult({
  /// Cloudflare account identifier.
  final String? accountId,

  /// upstreams and lingeringSubscribe are mutually exclusive.
  final GetMoqRelayConfig? config,
  final String? created,
  final GetMoqRelayFilter? filter,

  /// The ID of this resource.
  final String? id,
  final String? modified,
  final String? name,
  final String? relayId,

  /// "connected" when active, omitted otherwise.
  /// Available values: "connected".
  final String? status,
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config': ?config?.toMap(),
      'created': ?created,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'modified': ?modified,
      'name': ?name,
      'relayId': ?relayId,
      'status': ?status,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeNullableObject(
        map['config'],
        GetMoqRelayConfig.fromMap,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetMoqRelayFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      relayId: pulumi.decodeOptional(map['relayId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
