// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustOrganizationTrustSettings resources.
class const ZeroTrustOrganizationTrustSettingsState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Whether all accounts in the organization are trusted to use this account's cross-account Access resources.
  final pulumi.Input<bool?>? grantTrustToAllAccountsInOrg,

  /// Explicit account IDs trusted to use this account's cross-account Access resources. At most 100 unique valid account IDs are accepted. Omitted from responses when empty.
  final pulumi.Input<List<String>?>? trustingAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'grantTrustToAllAccountsInOrg': ?grantTrustToAllAccountsInOrg,
      'trustingAccounts': ?trustingAccounts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      grantTrustToAllAccountsInOrg: pulumi.decodeOptionalInput(
        map['grantTrustToAllAccountsInOrg'],
        pulumi.decodeBool,
      ),
      trustingAccounts: pulumi.decodeOptionalInput(
        map['trustingAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
