// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMoqRelayConfigLingeringSubscribe({
  required final pulumi.Input<bool> enabled,

  /// Relay-level ceiling on lingering subscribe timeout (ms). Default 30000.
  required final pulumi.Input<int> maxTimeoutMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'maxTimeoutMs': maxTimeoutMs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      maxTimeoutMs: pulumi.decodeInput(map['maxTimeoutMs'], pulumi.decodeInt),
    );
  }
}
