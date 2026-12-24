// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Permissions the identity has for keys, secrets, certificates and storage.
class const Permissions({
  /// Permissions to certificates
  final pulumi.Input<List<dynamic>?>? certificates,

  /// Permissions to keys
  final pulumi.Input<List<dynamic>?>? keys,

  /// Permissions to secrets
  final pulumi.Input<List<dynamic>?>? secrets,

  /// Permissions to storage accounts
  final pulumi.Input<List<dynamic>?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates': ?certificates,
      'keys': ?keys,
      'secrets': ?secrets,
      'storage': ?storage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      storage: pulumi.decodeOptionalInput(
        map['storage'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
