// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The key attributes.
class const KeyVaultKeyResponseAttributes({
  /// When the key was created.
  final pulumi.Input<double?>? created,

  /// Whether the key is enabled or not.
  final pulumi.Input<bool?>? enabled,

  /// When the key was updated.
  final pulumi.Input<double?>? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'enabled': ?enabled,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeNumber),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeNumber),
    );
  }
}
