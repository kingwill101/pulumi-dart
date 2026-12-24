// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_decrypted_credential_oauth2_authorization_code_token_params_entry.dart';

class const AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParams({
  /// A list of parameter map entries.
  /// Structure is documented below.
  final pulumi.Input<
    List<AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntry>?
  >?
  entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntry
            >,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntry,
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
          AuthConfigDecryptedCredentialOauth2AuthorizationCodeTokenParamsEntry
              .fromMap,
        ),
      ),
    );
  }
}
