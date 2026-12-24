// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_mtls_hostname_settings_setting.dart';

/// Input properties used for looking up and filtering ZeroTrustAccessMtlsHostnameSettings resources.
class const ZeroTrustAccessMtlsHostnameSettingsState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Request client certificates for this hostname in China. Can only be set to true if this zone is china network enabled.
  final pulumi.Input<bool?>? chinaNetwork,

  /// Client Certificate Forwarding is a feature that takes the client cert provided by the eyeball to the edge, and forwards it to the origin as a HTTP header to allow logging on the origin.
  final pulumi.Input<bool?>? clientCertificateForwarding,

  /// The hostname that these settings apply to.
  final pulumi.Input<String?>? hostname,
  final pulumi.Input<List<ZeroTrustAccessMtlsHostnameSettingsSetting>?>?
  settings,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'chinaNetwork': ?chinaNetwork,
      'clientCertificateForwarding': ?clientCertificateForwarding,
      'hostname': ?hostname,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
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
      chinaNetwork: pulumi.decodeOptionalInput(
        map['chinaNetwork'],
        pulumi.decodeBool,
      ),
      clientCertificateForwarding: pulumi.decodeOptionalInput(
        map['clientCertificateForwarding'],
        pulumi.decodeBool,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalInput(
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
