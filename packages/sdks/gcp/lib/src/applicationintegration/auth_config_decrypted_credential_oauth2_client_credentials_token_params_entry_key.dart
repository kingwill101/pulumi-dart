// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_decrypted_credential_oauth2_client_credentials_token_params_entry_key_literal_value.dart';

class const AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntryKey({
  /// Passing a literal value
  /// Structure is documented below.
  final pulumi.Input<
    AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntryKeyLiteralValue?
  >?
  literalValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'literalValue':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntryKeyLiteralValue,
            Map<String, dynamic>
          >(literalValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      literalValue: pulumi.decodeOptionalObjectInput(
        map['literalValue'],
        AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntryKeyLiteralValue
            .fromMap,
      ),
    );
  }
}
