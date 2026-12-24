// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deblock preprocessing configuration. **Note:** This configuration is not supported.
class const DeblockResponse({
  /// Enable deblocker. The default is `false`.
  required final pulumi.Input<bool> enabled,

  /// Set strength of the deblocker. Enter a value between 0 and 1. The higher the value, the stronger the block removal. 0 is no deblocking. The default is 0.
  required final pulumi.Input<double> strength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'strength': strength};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      strength: pulumi.decodeInput(map['strength'], pulumi.decodeNumber),
    );
  }
}
