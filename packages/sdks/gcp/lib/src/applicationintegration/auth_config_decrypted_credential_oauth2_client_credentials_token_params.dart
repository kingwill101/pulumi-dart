// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_decrypted_credential_oauth2_client_credentials_token_params_entry.dart';

class const AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParams({
  /// A list of parameter map entries.
  /// Structure is documented below.
  final pulumi.Input<
    List<AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntry>?
  >?
  entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntry
            >,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntry
              .fromMap,
        ),
      ),
    );
  }
}
