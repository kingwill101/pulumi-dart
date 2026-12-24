// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewaySettingsSettingsExtendedEmailMatching({
  /// Specify whether to match all variants of user emails (with + or . modifiers) used as criteria in Firewall policies.
  required final pulumi.Input<bool> enabled,

  /// Indicate that this setting was shared via the Orgs API and read only for the current account.
  required final pulumi.Input<bool> readOnly,

  /// Indicate the account tag of the account that shared this setting.
  required final pulumi.Input<String> sourceAccount,

  /// Indicate the version number of the setting.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'readOnly': readOnly,
      'sourceAccount': sourceAccount,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
      sourceAccount: pulumi.decodeInput(
        map['sourceAccount'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
