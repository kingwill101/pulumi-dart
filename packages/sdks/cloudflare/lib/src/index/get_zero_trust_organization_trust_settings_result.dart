// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustOrganizationTrustSettings.
class const GetZeroTrustOrganizationTrustSettingsResult({
  /// Identifier.
  final String? accountId,

  /// Whether all accounts in the organization are trusted to use this account's cross-account Access resources.
  final bool? grantTrustToAllAccountsInOrg,

  /// Identifier.
  final String? id,

  /// Explicit account IDs trusted to use this account's cross-account Access resources. At most 100 unique valid account IDs are accepted. Omitted from responses when empty.
  final List<String>? trustingAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'grantTrustToAllAccountsInOrg': ?grantTrustToAllAccountsInOrg,
      'id': ?id,
      'trustingAccounts': ?trustingAccounts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      grantTrustToAllAccountsInOrg: pulumi.decodeOptional(
        map['grantTrustToAllAccountsInOrg'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      trustingAccounts: pulumi.decodeOptional(
        map['trustingAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
