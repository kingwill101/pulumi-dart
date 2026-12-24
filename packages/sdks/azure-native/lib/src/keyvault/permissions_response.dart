// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Permissions the identity has for keys, secrets, certificates and storage.
class const PermissionsResponse({
  /// Permissions to certificates
  final pulumi.Input<List<String>?>? certificates,

  /// Permissions to keys
  final pulumi.Input<List<String>?>? keys,

  /// Permissions to secrets
  final pulumi.Input<List<String>?>? secrets,

  /// Permissions to storage accounts
  final pulumi.Input<List<String>?>? storage,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storage: pulumi.decodeOptionalInput(
        map['storage'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
