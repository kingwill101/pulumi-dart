// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_authorization_credential_api_key_credential.dart';
import 'app_authorization_credential_oauth2_credential.dart';

class const AppAuthorizationCredential({
  /// API key credential information. See `apiKeyCredential` Block for details.
  final pulumi.Input<List<AppAuthorizationCredentialApiKeyCredential>?>?
  apiKeyCredentials,

  /// OAuth2 client credential information. See `oauth2Credential` Block for details.
  final pulumi.Input<AppAuthorizationCredentialOauth2Credential?>?
  oauth2Credential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppAuthorizationCredentialApiKeyCredential>,
            List<Map<String, dynamic>>
          >(
            apiKeyCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  AppAuthorizationCredentialApiKeyCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauth2Credential':
          ?pulumi.Input.mapOptionalInputValue<
            AppAuthorizationCredentialOauth2Credential,
            Map<String, dynamic>
          >(oauth2Credential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyCredentials: pulumi.decodeOptionalInput(
        map['apiKeyCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          AppAuthorizationCredentialApiKeyCredential.fromMap,
        ),
      ),
      oauth2Credential: pulumi.decodeOptionalObjectInput(
        map['oauth2Credential'],
        AppAuthorizationCredentialOauth2Credential.fromMap,
      ),
    );
  }
}
