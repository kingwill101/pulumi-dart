// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_variable_response.dart';
import 'oauth2_auth_code_flow_response.dart';
import 'oauth2_client_credentials_response.dart';
import 'oauth2_jwt_bearer_response.dart';
import 'ssh_public_key_response.dart';
import 'user_password_response.dart';

/// AuthConfig defines details of a authentication type.
class const AuthConfigResponse({
  /// List containing additional auth configs.
  required final pulumi.Input<List<ConfigVariableResponse>> additionalVariables,

  /// Identifier key for auth config
  required final pulumi.Input<String> authKey,

  /// The type of authentication configured.
  required final pulumi.Input<String> authType,

  /// Oauth2AuthCodeFlow.
  required final pulumi.Input<Oauth2AuthCodeFlowResponse> oauth2AuthCodeFlow,

  /// Oauth2ClientCredentials.
  required final pulumi.Input<Oauth2ClientCredentialsResponse>
  oauth2ClientCredentials,

  /// Oauth2JwtBearer.
  required final pulumi.Input<Oauth2JwtBearerResponse> oauth2JwtBearer,

  /// SSH Public Key.
  required final pulumi.Input<SshPublicKeyResponse> sshPublicKey,

  /// UserPassword.
  required final pulumi.Input<UserPasswordResponse> userPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          pulumi.Input.mapInputValue<
            List<ConfigVariableResponse>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authKey': authKey,
      'authType': authType,
      'oauth2AuthCodeFlow':
          pulumi.Input.mapInputValue<
            Oauth2AuthCodeFlowResponse,
            Map<String, dynamic>
          >(oauth2AuthCodeFlow, (value) => value.toMap()),
      'oauth2ClientCredentials':
          pulumi.Input.mapInputValue<
            Oauth2ClientCredentialsResponse,
            Map<String, dynamic>
          >(oauth2ClientCredentials, (value) => value.toMap()),
      'oauth2JwtBearer':
          pulumi.Input.mapInputValue<
            Oauth2JwtBearerResponse,
            Map<String, dynamic>
          >(oauth2JwtBearer, (value) => value.toMap()),
      'sshPublicKey':
          pulumi.Input.mapInputValue<
            SshPublicKeyResponse,
            Map<String, dynamic>
          >(sshPublicKey, (value) => value.toMap()),
      'userPassword':
          pulumi.Input.mapInputValue<
            UserPasswordResponse,
            Map<String, dynamic>
          >(userPassword, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeInput(
        map['additionalVariables'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigVariableResponse.fromMap),
      ),
      authKey: pulumi.decodeInput(map['authKey'], pulumi.decodeString),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      oauth2AuthCodeFlow: pulumi.decodeObjectInput(
        map['oauth2AuthCodeFlow'],
        Oauth2AuthCodeFlowResponse.fromMap,
      ),
      oauth2ClientCredentials: pulumi.decodeObjectInput(
        map['oauth2ClientCredentials'],
        Oauth2ClientCredentialsResponse.fromMap,
      ),
      oauth2JwtBearer: pulumi.decodeObjectInput(
        map['oauth2JwtBearer'],
        Oauth2JwtBearerResponse.fromMap,
      ),
      sshPublicKey: pulumi.decodeObjectInput(
        map['sshPublicKey'],
        SshPublicKeyResponse.fromMap,
      ),
      userPassword: pulumi.decodeObjectInput(
        map['userPassword'],
        UserPasswordResponse.fromMap,
      ),
    );
  }
}
