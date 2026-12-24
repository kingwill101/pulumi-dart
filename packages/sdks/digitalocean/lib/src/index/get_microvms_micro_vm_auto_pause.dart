// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmsMicroVmAutoPause({
  /// Whether auto-pause is enabled. Forces recreation on change (no in-place API path).
  required final pulumi.Input<bool> enabled,

  /// Idle timeout as a Go duration string (e.g. '5m', '30s'). Updates in place.
  required final pulumi.Input<String> idleTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'idleTimeout': idleTimeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      idleTimeout: pulumi.decodeInput(map['idleTimeout'], pulumi.decodeString),
    );
  }
}
