// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_provider_config_state.dart';
import 'google_cloud_identitytoolkit_admin_v2_totp_mfa_provider_config.dart';

/// ProviderConfig describes the supported MFA providers along with their configurations.
class const GoogleCloudIdentitytoolkitAdminV2ProviderConfig({
  /// Describes the state of the MultiFactor Authentication type.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2ProviderConfigState?>?
  state,

  /// TOTP MFA provider config for this project.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2TotpMfaProviderConfig?>?
  totpProviderConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2ProviderConfigState,
            String
          >(state, (value) => value.wireValue),
      'totpProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2TotpMfaProviderConfig,
            Map<String, dynamic>
          >(totpProviderConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        GoogleCloudIdentitytoolkitAdminV2ProviderConfigState.fromValue,
      ),
      totpProviderConfig: pulumi.decodeOptionalObjectInput(
        map['totpProviderConfig'],
        GoogleCloudIdentitytoolkitAdminV2TotpMfaProviderConfig.fromMap,
      ),
    );
  }
}
