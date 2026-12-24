// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deblock preprocessing configuration. **Note:** This configuration is not supported.
class const Deblock({
  /// Enable deblocker. The default is `false`.
  final pulumi.Input<bool?>? enabled,

  /// Set strength of the deblocker. Enter a value between 0 and 1. The higher the value, the stronger the block removal. 0 is no deblocking. The default is 0.
  final pulumi.Input<double?>? strength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'strength': ?strength};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      strength: pulumi.decodeOptionalInput(
        map['strength'],
        pulumi.decodeNumber,
      ),
    );
  }
}
