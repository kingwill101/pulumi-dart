// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configurations of the API Security add-on.
class const GoogleCloudApigeeV1ApiSecurityConfigResponse({
  /// Flag that specifies whether the API security add-on is enabled.
  required final pulumi.Input<bool> enabled,

  /// Time at which the API Security add-on expires in in milliseconds since epoch. If unspecified, the add-on will never expire.
  required final pulumi.Input<String> expiresAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'expiresAt': expiresAt};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
    );
  }
}
