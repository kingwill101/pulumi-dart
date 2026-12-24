// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_provider_config_response.dart';

/// Options related to MultiFactor Authentication for the project.
class const GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigResponse({
  /// A list of usable second factors for this project.
  required final pulumi.Input<List<String>> enabledProviders,

  /// A list of usable second factors for this project along with their configurations. This field does not support phone based MFA, for that use the 'enabled_providers' field.
  required final pulumi.Input<
    List<GoogleCloudIdentitytoolkitAdminV2ProviderConfigResponse>
  >
  providerConfigs,

  /// Whether MultiFactor Authentication has been enabled for this project.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledProviders': enabledProviders,
      'providerConfigs':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIdentitytoolkitAdminV2ProviderConfigResponse>,
            List<Map<String, dynamic>>
          >(
            providerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIdentitytoolkitAdminV2ProviderConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledProviders: pulumi.decodeInput(
        map['enabledProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerConfigs: pulumi.decodeInput(
        map['providerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIdentitytoolkitAdminV2ProviderConfigResponse.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
