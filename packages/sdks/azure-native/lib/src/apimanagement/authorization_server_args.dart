// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_method.dart';
import 'token_body_parameter_contract.dart';

/// {@template pulumi_apimanagement_authorization_server_args_doc}
/// The set of arguments for AuthorizationServer.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_authorization_server_args_doc}
class const AuthorizationServerArgs({
  /// OAuth authorization endpoint. See http://tools.ietf.org/html/rfc6749#section-3.2.
  required final pulumi.Input<String> authorizationEndpoint,

  /// HTTP verbs supported by the authorization endpoint. GET must be always present. POST is optional.
  final pulumi.Input<List<AuthorizationMethod>?>? authorizationMethods,

  /// Identifier of the authorization server.
  final pulumi.Input<String?>? authsid,

  /// Specifies the mechanism by which access token is passed to the API.
  final pulumi.Input<List<dynamic>?>? bearerTokenSendingMethods,

  /// Method of authentication supported by the token endpoint of this authorization server. Possible values are Basic and/or Body. When Body is specified, client credentials and other parameters are passed within the request body in the application/x-www-form-urlencoded format.
  final pulumi.Input<List<dynamic>?>? clientAuthenticationMethod,

  /// Client or app id registered with this authorization server.
  required final pulumi.Input<String> clientId,

  /// Optional reference to a page where client or app registration for this authorization server is performed. Contains absolute URL to entity being referenced.
  required final pulumi.Input<String> clientRegistrationEndpoint,

  /// Client or app secret registered with this authorization server. This property will not be filled on 'GET' operations! Use '/listSecrets' POST request to get the value.
  final pulumi.Input<String?>? clientSecret,

  /// Access token scope that is going to be requested by default. Can be overridden at the API level. Should be provided in the form of a string containing space-delimited values.
  final pulumi.Input<String?>? defaultScope,

  /// Description of the authorization server. Can contain HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// User-friendly authorization server name.
  required final pulumi.Input<String> displayName,

  /// Form of an authorization grant, which the client uses to request the access token.
  required final pulumi.Input<List<dynamic>> grantTypes,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Can be optionally specified when resource owner password grant type is supported by this authorization server. Default resource owner password.
  final pulumi.Input<String?>? resourceOwnerPassword,

  /// Can be optionally specified when resource owner password grant type is supported by this authorization server. Default resource owner username.
  final pulumi.Input<String?>? resourceOwnerUsername,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// If true, authorization server will include state parameter from the authorization request to its response. Client may use state parameter to raise protocol security.
  final pulumi.Input<bool?>? supportState,

  /// Additional parameters required by the token endpoint of this authorization server represented as an array of JSON objects with name and value string properties, i.e. {"name" : "name value", "value": "a value"}.
  final pulumi.Input<List<TokenBodyParameterContract>?>? tokenBodyParameters,

  /// OAuth token endpoint. Contains absolute URI to entity being referenced.
  final pulumi.Input<String?>? tokenEndpoint,

  /// If true, the authorization server will be used in the API documentation in the developer portal. False by default if no value is provided.
  final pulumi.Input<bool?>? useInApiDocumentation,

  /// If true, the authorization server may be used in the developer portal test console. True by default if no value is provided.
  final pulumi.Input<bool?>? useInTestConsole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationEndpoint': authorizationEndpoint,
      'authorizationMethods':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorizationMethod>,
            List<String>
          >(
            authorizationMethods,
            (value) => pulumi.Input.encodeList<AuthorizationMethod, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'authsid': ?authsid,
      'bearerTokenSendingMethods': ?bearerTokenSendingMethods,
      'clientAuthenticationMethod': ?clientAuthenticationMethod,
      'clientId': clientId,
      'clientRegistrationEndpoint': clientRegistrationEndpoint,
      'clientSecret': ?clientSecret,
      'defaultScope': ?defaultScope,
      'description': ?description,
      'displayName': displayName,
      'grantTypes': grantTypes,
      'resourceGroupName': resourceGroupName,
      'resourceOwnerPassword': ?resourceOwnerPassword,
      'resourceOwnerUsername': ?resourceOwnerUsername,
      'serviceName': serviceName,
      'supportState': ?supportState,
      'tokenBodyParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<TokenBodyParameterContract>,
            List<Map<String, dynamic>>
          >(
            tokenBodyParameters,
            (value) =>
                pulumi.Input.encodeList<
                  TokenBodyParameterContract,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tokenEndpoint': ?tokenEndpoint,
      'useInApiDocumentation': ?useInApiDocumentation,
      'useInTestConsole': ?useInTestConsole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationEndpoint: pulumi.decodeInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      authorizationMethods: pulumi.decodeOptionalInput(
        map['authorizationMethods'],
        (value) => pulumi.decodeEnumList(value, AuthorizationMethod.fromValue),
      ),
      authsid: pulumi.decodeOptionalInput(map['authsid'], pulumi.decodeString),
      bearerTokenSendingMethods: pulumi.decodeOptionalInput(
        map['bearerTokenSendingMethods'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      clientAuthenticationMethod: pulumi.decodeOptionalInput(
        map['clientAuthenticationMethod'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientRegistrationEndpoint: pulumi.decodeInput(
        map['clientRegistrationEndpoint'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      defaultScope: pulumi.decodeOptionalInput(
        map['defaultScope'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      grantTypes: pulumi.decodeInput(
        map['grantTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceOwnerPassword: pulumi.decodeOptionalInput(
        map['resourceOwnerPassword'],
        pulumi.decodeString,
      ),
      resourceOwnerUsername: pulumi.decodeOptionalInput(
        map['resourceOwnerUsername'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      supportState: pulumi.decodeOptionalInput(
        map['supportState'],
        pulumi.decodeBool,
      ),
      tokenBodyParameters: pulumi.decodeOptionalInput(
        map['tokenBodyParameters'],
        (value) =>
            pulumi.decodeObjectList(value, TokenBodyParameterContract.fromMap),
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      useInApiDocumentation: pulumi.decodeOptionalInput(
        map['useInApiDocumentation'],
        pulumi.decodeBool,
      ),
      useInTestConsole: pulumi.decodeOptionalInput(
        map['useInTestConsole'],
        pulumi.decodeBool,
      ),
    );
  }
}
