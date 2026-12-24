// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_mfa_provider_config.dart';

class const ConfigMfa({
  /// A list of usable second factors for this project.
  /// Each value may be one of: `PHONE_SMS`.
  final pulumi.Input<List<String>?>? enabledProviders,

  /// A list of usable second factors for this project along with their configurations.
  /// This field does not support phone based MFA, for that use the 'enabledProviders' field.
  /// Structure is documented below.
  final pulumi.Input<List<ConfigMfaProviderConfig>?>? providerConfigs,

  /// Whether MultiFactor Authentication has been enabled for this project.
  /// Possible values are: `DISABLED`, `ENABLED`, `MANDATORY`.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledProviders': ?enabledProviders,
      'providerConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigMfaProviderConfig>,
            List<Map<String, dynamic>>
          >(
            providerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigMfaProviderConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledProviders: pulumi.decodeOptionalInput(
        map['enabledProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerConfigs: pulumi.decodeOptionalInput(
        map['providerConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigMfaProviderConfig.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
