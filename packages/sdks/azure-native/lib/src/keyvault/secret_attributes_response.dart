// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The secret management attributes.
class const SecretAttributesResponse({
  /// Creation time in seconds since 1970-01-01T00:00:00Z.
  required final pulumi.Input<int> created,

  /// Determines whether the object is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Expiry date in seconds since 1970-01-01T00:00:00Z.
  final pulumi.Input<int?>? expires,

  /// Not before date in seconds since 1970-01-01T00:00:00Z.
  final pulumi.Input<int?>? notBefore,

  /// Last updated time in seconds since 1970-01-01T00:00:00Z.
  required final pulumi.Input<int> updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'enabled': ?enabled,
      'expires': ?expires,
      'notBefore': ?notBefore,
      'updated': updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeInt),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expires: pulumi.decodeOptionalInput(map['expires'], pulumi.decodeInt),
      notBefore: pulumi.decodeOptionalInput(map['notBefore'], pulumi.decodeInt),
      updated: pulumi.decodeInput(map['updated'], pulumi.decodeInt),
    );
  }
}
