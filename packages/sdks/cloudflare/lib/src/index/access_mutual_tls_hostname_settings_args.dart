// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_mutual_tls_hostname_settings_setting.dart';

/// {@template pulumi_index_access_mutual_tls_hostname_settings_access_mutual_tls_hostname_settings_args_doc}
/// The set of arguments for AccessMutualTlsHostnameSettings.
/// {@endtemplate}
/// {@macro pulumi_index_access_mutual_tls_hostname_settings_access_mutual_tls_hostname_settings_args_doc}
class const AccessMutualTlsHostnameSettingsArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<List<AccessMutualTlsHostnameSettingsSetting>>
  settings,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'settings':
          pulumi.Input.mapInputValue<
            List<AccessMutualTlsHostnameSettingsSetting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<
                  AccessMutualTlsHostnameSettingsSetting,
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
          AccessMutualTlsHostnameSettingsSetting.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
