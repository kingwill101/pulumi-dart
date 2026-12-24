// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The secret management attributes.
class const SecretAttributes({
  /// Determines whether the object is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Expiry date in seconds since 1970-01-01T00:00:00Z.
  final pulumi.Input<int?>? expires,

  /// Not before date in seconds since 1970-01-01T00:00:00Z.
  final pulumi.Input<int?>? notBefore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'expires': ?expires,
      'notBefore': ?notBefore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expires: pulumi.decodeOptionalInput(map['expires'], pulumi.decodeInt),
      notBefore: pulumi.decodeOptionalInput(map['notBefore'], pulumi.decodeInt),
    );
  }
}
