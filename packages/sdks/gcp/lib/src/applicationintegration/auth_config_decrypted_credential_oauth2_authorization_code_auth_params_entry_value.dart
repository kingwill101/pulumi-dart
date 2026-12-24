// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_decrypted_credential_oauth2_authorization_code_auth_params_entry_value_literal_value.dart';

class const AuthConfigDecryptedCredentialOauth2AuthorizationCodeAuthParamsEntryValue({
  /// Passing a literal value
  /// Structure is documented below.
  final pulumi.Input<
    AuthConfigDecryptedCredentialOauth2AuthorizationCodeAuthParamsEntryValueLiteralValue?
  >?
  literalValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'literalValue':
          ?pulumi.Input.mapOptionalInputValue<
            AuthConfigDecryptedCredentialOauth2AuthorizationCodeAuthParamsEntryValueLiteralValue,
            Map<String, dynamic>
          >(literalValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      literalValue: pulumi.decodeOptionalObjectInput(
        map['literalValue'],
        AuthConfigDecryptedCredentialOauth2AuthorizationCodeAuthParamsEntryValueLiteralValue
            .fromMap,
      ),
    );
  }
}
