// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The object attributes managed by the Azure Key Vault service.
class KeyAttributes {
  /// Determines whether or not the object is enabled.
  final pulumi.Input<bool?>? enabled;

  /// Expiry date in seconds since 1970-01-01T00:00:00Z.
  final pulumi.Input<double?>? expires;

  /// Indicates if the private key can be exported.
  final pulumi.Input<bool?>? exportable;

  /// Not before date in seconds since 1970-01-01T00:00:00Z.
  final pulumi.Input<double?>? notBefore;

  /// Creates a new [KeyAttributes].
  /// [enabled] Determines whether or not the object is enabled.
  /// [expires] Expiry date in seconds since 1970-01-01T00:00:00Z.
  /// [exportable] Indicates if the private key can be exported.
  /// [notBefore] Not before date in seconds since 1970-01-01T00:00:00Z.
  new({
    this.enabled,
    this.expires,
    pulumi.Input<bool?>? exportable,
    this.notBefore,
  }) : exportable = exportable ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'expires': ?expires,
      'exportable': ?exportable,
      'notBefore': ?notBefore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expires: pulumi.decodeOptionalInput(map['expires'], pulumi.decodeNumber),
      exportable: pulumi.decodeOptionalInput(
        map['exportable'],
        pulumi.decodeBool,
      ),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
        pulumi.decodeNumber,
      ),
    );
  }
}
