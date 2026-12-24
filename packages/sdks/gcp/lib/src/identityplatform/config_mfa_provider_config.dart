// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_mfa_provider_config_totp_provider_config.dart';

class const ConfigMfaProviderConfig({
  /// Whether MultiFactor Authentication has been enabled for this project.
  /// Possible values are: `DISABLED`, `ENABLED`, `MANDATORY`.
  final pulumi.Input<String?>? state,

  /// TOTP MFA provider config for this project.
  /// Structure is documented below.
  final pulumi.Input<ConfigMfaProviderConfigTotpProviderConfig?>?
  totpProviderConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state': ?state,
      'totpProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMfaProviderConfigTotpProviderConfig,
            Map<String, dynamic>
          >(totpProviderConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      totpProviderConfig: pulumi.decodeOptionalObjectInput(
        map['totpProviderConfig'],
        ConfigMfaProviderConfigTotpProviderConfig.fromMap,
      ),
    );
  }
}
