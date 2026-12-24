// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEncryptionByDefault.
class const GetEncryptionByDefaultResult({
  /// Whether or not default EBS encryption is enabled. Returns as `true` or `false`.
  final bool? enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'id': ?id, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
