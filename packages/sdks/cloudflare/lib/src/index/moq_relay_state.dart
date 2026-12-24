// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'moq_relay_config.dart';

/// Input properties used for looking up and filtering MoqRelay resources.
class const MoqRelayState({
  /// Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,

  /// upstreams and lingeringSubscribe are mutually exclusive.
  final pulumi.Input<MoqRelayConfig?>? config,
  final pulumi.Input<String?>? created,
  final pulumi.Input<String?>? modified,

  /// Human-readable name for the relay.
  final pulumi.Input<String?>? name,

  /// "connected" when active, omitted otherwise.
  /// Available values: "connected".
  final pulumi.Input<String?>? status,

  /// Full access token (publish + subscribe). Treat as sensitive.
  final pulumi.Input<String?>? tokenPublishSubscribe,

  /// Subscribe-only token. Treat as sensitive.
  final pulumi.Input<String?>? tokenSubscribe,

  /// Server-generated unique identifier (32 hex chars).
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            MoqRelayConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'created': ?created,
      'modified': ?modified,
      'name': ?name,
      'status': ?status,
      'tokenPublishSubscribe': ?tokenPublishSubscribe,
      'tokenSubscribe': ?tokenSubscribe,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        MoqRelayConfig.fromMap,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tokenPublishSubscribe: pulumi.decodeOptionalInput(
        map['tokenPublishSubscribe'],
        pulumi.decodeString,
      ),
      tokenSubscribe: pulumi.decodeOptionalInput(
        map['tokenSubscribe'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
