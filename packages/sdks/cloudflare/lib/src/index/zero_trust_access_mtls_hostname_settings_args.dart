// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_mtls_hostname_settings_setting.dart';

/// {@template pulumi_index_zero_trust_access_mtls_hostname_settings_zero_trust_access_mtls_hostname_settings_args_doc}
/// The set of arguments for ZeroTrustAccessMtlsHostnameSettings.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_mtls_hostname_settings_zero_trust_access_mtls_hostname_settings_args_doc}
class const ZeroTrustAccessMtlsHostnameSettingsArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<List<ZeroTrustAccessMtlsHostnameSettingsSetting>>
  settings,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'settings':
          pulumi.Input.mapInputValue<
            List<ZeroTrustAccessMtlsHostnameSettingsSetting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessMtlsHostnameSettingsSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessMtlsHostnameSettingsSetting.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
