// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_auth_config_additional_variable.dart';
import 'connection_auth_config_oauth2_auth_code_flow.dart';
import 'connection_auth_config_oauth2_client_credentials.dart';
import 'connection_auth_config_oauth2_jwt_bearer.dart';
import 'connection_auth_config_ssh_public_key.dart';
import 'connection_auth_config_user_password.dart';

class const ConnectionAuthConfig({
  /// List containing additional auth configs.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionAuthConfigAdditionalVariable>?>?
  additionalVariables,

  /// The type of authentication configured.
  final pulumi.Input<String?>? authKey,

  /// authType of the Connection
  /// Possible values are: `USER_PASSWORD`.
  required final pulumi.Input<String> authType,

  /// Parameters to support Oauth 2.0 Auth Code Grant Authentication.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigOauth2AuthCodeFlow?>?
  oauth2AuthCodeFlow,

  /// OAuth3 Client Credentials for Authentication.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigOauth2ClientCredentials?>?
  oauth2ClientCredentials,

  /// OAuth2 JWT Bearer for Authentication.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigOauth2JwtBearer?>? oauth2JwtBearer,

  /// SSH Public Key for Authentication.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigSshPublicKey?>? sshPublicKey,

  /// User password for Authentication.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigUserPassword?>? userPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionAuthConfigAdditionalVariable>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionAuthConfigAdditionalVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authKey': ?authKey,
      'authType': authType,
      'oauth2AuthCodeFlow':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigOauth2AuthCodeFlow,
            Map<String, dynamic>
          >(oauth2AuthCodeFlow, (value) => value.toMap()),
      'oauth2ClientCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigOauth2ClientCredentials,
            Map<String, dynamic>
          >(oauth2ClientCredentials, (value) => value.toMap()),
      'oauth2JwtBearer':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigOauth2JwtBearer,
            Map<String, dynamic>
          >(oauth2JwtBearer, (value) => value.toMap()),
      'sshPublicKey':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigSshPublicKey,
            Map<String, dynamic>
          >(sshPublicKey, (value) => value.toMap()),
      'userPassword':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigUserPassword,
            Map<String, dynamic>
          >(userPassword, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeOptionalInput(
        map['additionalVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionAuthConfigAdditionalVariable.fromMap,
        ),
      ),
      authKey: pulumi.decodeOptionalInput(map['authKey'], pulumi.decodeString),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      oauth2AuthCodeFlow: pulumi.decodeOptionalObjectInput(
        map['oauth2AuthCodeFlow'],
        ConnectionAuthConfigOauth2AuthCodeFlow.fromMap,
      ),
      oauth2ClientCredentials: pulumi.decodeOptionalObjectInput(
        map['oauth2ClientCredentials'],
        ConnectionAuthConfigOauth2ClientCredentials.fromMap,
      ),
      oauth2JwtBearer: pulumi.decodeOptionalObjectInput(
        map['oauth2JwtBearer'],
        ConnectionAuthConfigOauth2JwtBearer.fromMap,
      ),
      sshPublicKey: pulumi.decodeOptionalObjectInput(
        map['sshPublicKey'],
        ConnectionAuthConfigSshPublicKey.fromMap,
      ),
      userPassword: pulumi.decodeOptionalObjectInput(
        map['userPassword'],
        ConnectionAuthConfigUserPassword.fromMap,
      ),
    );
  }
}
