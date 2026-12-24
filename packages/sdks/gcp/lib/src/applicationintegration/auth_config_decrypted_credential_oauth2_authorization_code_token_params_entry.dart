// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_decrypted_credential_oauth2_authorization_code_token_params_entry_key.dart';
import 'auth_config_decrypted_credential_oauth2_authorization_code_token_params_entry_value.dart';

class const AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntry({
  /// Key of the map entry.
  /// Structure is documented below.
  final pulumi.Input<
    AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntryKey?
  >?
  key,

  /// Value of the map entry.
  /// Structure is documented below.
  final pulumi.Input<
    AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntryValue?
  >?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntryKey,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntryValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntryKey
            .fromMap,
      ),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntryValue
            .fromMap,
      ),
    );
  }
}
