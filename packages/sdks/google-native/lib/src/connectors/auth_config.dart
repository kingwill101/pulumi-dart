// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_auth_type.dart';
import 'config_variable.dart';
import 'oauth2_auth_code_flow.dart';
import 'oauth2_client_credentials.dart';
import 'oauth2_jwt_bearer.dart';
import 'ssh_public_key.dart';
import 'user_password.dart';

/// AuthConfig defines details of a authentication type.
class const AuthConfig({
  /// List containing additional auth configs.
  final pulumi.Input<List<ConfigVariable>?>? additionalVariables,

  /// Identifier key for auth config
  final pulumi.Input<String?>? authKey,

  /// The type of authentication configured.
  final pulumi.Input<AuthConfigAuthType?>? authType,

  /// Oauth2AuthCodeFlow.
  final pulumi.Input<Oauth2AuthCodeFlow?>? oauth2AuthCodeFlow,

  /// Oauth2ClientCredentials.
  final pulumi.Input<Oauth2ClientCredentials?>? oauth2ClientCredentials,

  /// Oauth2JwtBearer.
  final pulumi.Input<Oauth2JwtBearer?>? oauth2JwtBearer,

  /// SSH Public Key.
  final pulumi.Input<SshPublicKey?>? sshPublicKey,

  /// UserPassword.
  final pulumi.Input<UserPassword?>? userPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigVariable>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<ConfigVariable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'authKey': ?authKey,
      'authType':
          ?pulumi.Input.mapOptionalInputValue<AuthConfigAuthType, String>(
            authType,
            (value) => value.wireValue,
          ),
      'oauth2AuthCodeFlow':
          ?pulumi.Input.mapOptionalInputValue<
            Oauth2AuthCodeFlow,
            Map<String, dynamic>
          >(oauth2AuthCodeFlow, (value) => value.toMap()),
      'oauth2ClientCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            Oauth2ClientCredentials,
            Map<String, dynamic>
          >(oauth2ClientCredentials, (value) => value.toMap()),
      'oauth2JwtBearer':
          ?pulumi.Input.mapOptionalInputValue<
            Oauth2JwtBearer,
            Map<String, dynamic>
          >(oauth2JwtBearer, (value) => value.toMap()),
      'sshPublicKey':
          ?pulumi.Input.mapOptionalInputValue<
            SshPublicKey,
            Map<String, dynamic>
          >(sshPublicKey, (value) => value.toMap()),
      'userPassword':
          ?pulumi.Input.mapOptionalInputValue<
            UserPassword,
            Map<String, dynamic>
          >(userPassword, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeOptionalInput(
        map['additionalVariables'],
        (value) => pulumi.decodeObjectList(value, ConfigVariable.fromMap),
      ),
      authKey: pulumi.decodeOptionalInput(map['authKey'], pulumi.decodeString),
      authType: pulumi.decodeEnumOptionalInput(
        map['authType'],
        AuthConfigAuthType.fromValue,
      ),
      oauth2AuthCodeFlow: pulumi.decodeOptionalObjectInput(
        map['oauth2AuthCodeFlow'],
        Oauth2AuthCodeFlow.fromMap,
      ),
      oauth2ClientCredentials: pulumi.decodeOptionalObjectInput(
        map['oauth2ClientCredentials'],
        Oauth2ClientCredentials.fromMap,
      ),
      oauth2JwtBearer: pulumi.decodeOptionalObjectInput(
        map['oauth2JwtBearer'],
        Oauth2JwtBearer.fromMap,
      ),
      sshPublicKey: pulumi.decodeOptionalObjectInput(
        map['sshPublicKey'],
        SshPublicKey.fromMap,
      ),
      userPassword: pulumi.decodeOptionalObjectInput(
        map['userPassword'],
        UserPassword.fromMap,
      ),
    );
  }
}
