// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MoqRelayConfigLingeringSubscribe({
  final pulumi.Input<bool?>? enabled,

  /// Relay-level ceiling on lingering subscribe timeout (ms). Default 30000.
  final pulumi.Input<int?>? maxTimeoutMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'maxTimeoutMs': ?maxTimeoutMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxTimeoutMs: pulumi.decodeOptionalInput(
        map['maxTimeoutMs'],
        pulumi.decodeInt,
      ),
    );
  }
}
