// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_mtls_hostname_settings_get_zero_trust_access_mtls_hostname_settings_args_doc}
/// Arguments for getZeroTrustAccessMtlsHostnameSettings.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_mtls_hostname_settings_get_zero_trust_access_mtls_hostname_settings_args_doc}
class const GetZeroTrustAccessMtlsHostnameSettingsArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
