// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainAdvancedSecurityOption({
  /// Whether node to node encryption is enabled.
  required final pulumi.Input<bool> enabled,

  /// Whether the internal user database is enabled.
  required final pulumi.Input<bool> internalUserDatabaseEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'internalUserDatabaseEnabled': internalUserDatabaseEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      internalUserDatabaseEnabled: pulumi.decodeInput(
        map['internalUserDatabaseEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
