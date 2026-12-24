// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MicrovmAutoPause({
  /// Whether the MicroVM pauses after it has been idle for `idleTimeout`. A change forces a new MicroVM.
  required final pulumi.Input<bool> enabled,

  /// How long the MicroVM must be idle before it pauses, as a duration such as `5m` or `30s`. A change is applied in place.
  final pulumi.Input<String?>? idleTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'idleTimeout': ?idleTimeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      idleTimeout: pulumi.decodeOptionalInput(
        map['idleTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
