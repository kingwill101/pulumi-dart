// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_totp_mfa_provider_config_response.dart';

/// ProviderConfig describes the supported MFA providers along with their configurations.
class const GoogleCloudIdentitytoolkitAdminV2ProviderConfigResponse({
  /// Describes the state of the MultiFactor Authentication type.
  required final pulumi.Input<String> state,

  /// TOTP MFA provider config for this project.
  required final pulumi.Input<
    GoogleCloudIdentitytoolkitAdminV2TotpMfaProviderConfigResponse
  >
  totpProviderConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state': state,
      'totpProviderConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudIdentitytoolkitAdminV2TotpMfaProviderConfigResponse,
            Map<String, dynamic>
          >(totpProviderConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      totpProviderConfig: pulumi.decodeObjectInput(
        map['totpProviderConfig'],
        GoogleCloudIdentitytoolkitAdminV2TotpMfaProviderConfigResponse.fromMap,
      ),
    );
  }
}
