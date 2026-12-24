// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_server_token_body_parameter.dart';

/// {@template pulumi_apimanagement_authorization_server_authorization_server_args_doc}
/// The set of arguments for AuthorizationServer.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_authorization_server_authorization_server_args_doc}
class const AuthorizationServerArgs({
  /// The name of the API Management Service in which this Authorization Server should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The OAUTH Authorization Endpoint.
  required final pulumi.Input<String> authorizationEndpoint,

  /// The HTTP Verbs supported by the Authorization Endpoint. Possible values are `DELETE`, `GET`, `HEAD`, `OPTIONS`, `PATCH`, `POST`, `PUT` and `TRACE`.
  ///
  /// &gt; **Note:** `GET` must always be present.
  required final pulumi.Input<List<String>> authorizationMethods,

  /// The mechanism by which Access Tokens are passed to the API. Possible values are `authorizationHeader` and `query`.
  final pulumi.Input<List<String>?>? bearerTokenSendingMethods,

  /// The Authentication Methods supported by the Token endpoint of this Authorization Server.. Possible values are `Basic` and `Body`.
  final pulumi.Input<List<String>?>? clientAuthenticationMethods,

  /// The Client/App ID registered with this Authorization Server.
  required final pulumi.Input<String> clientId,

  /// The URI of page where Client/App Registration is performed for this Authorization Server.
  required final pulumi.Input<String> clientRegistrationEndpoint,

  /// The Client/App Secret registered with this Authorization Server.
  final pulumi.Input<String?>? clientSecret,

  /// The Default Scope used when requesting an Access Token, specified as a string containing space-delimited values.
  final pulumi.Input<String?>? defaultScope,

  /// A description of the Authorization Server, which may contain HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// The user-friendly name of this Authorization Server.
  required final pulumi.Input<String> displayName,

  /// Form of Authorization Grants required when requesting an Access Token. Possible values are `authorizationCode`, `clientCredentials`, `implicit` and `resourceOwnerPassword`.
  required final pulumi.Input<List<String>> grantTypes,

  /// The name of this Authorization Server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The password associated with the Resource Owner.
  ///
  /// &gt; **Note:** This can only be specified when `grantType` includes `resourceOwnerPassword`.
  final pulumi.Input<String?>? resourceOwnerPassword,

  /// The username associated with the Resource Owner.
  ///
  /// &gt; **Note:** This can only be specified when `grantType` includes `resourceOwnerPassword`.
  final pulumi.Input<String?>? resourceOwnerUsername,

  /// Does this Authorization Server support State? If this is set to `true` the client may use the state parameter to raise protocol security.
  final pulumi.Input<bool?>? supportState,

  /// A `tokenBodyParameter` block as defined below.
  final pulumi.Input<List<AuthorizationServerTokenBodyParameter>?>?
  tokenBodyParameters,

  /// The OAUTH Token Endpoint.
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'authorizationEndpoint': authorizationEndpoint,
      'authorizationMethods': authorizationMethods,
      'bearerTokenSendingMethods': ?bearerTokenSendingMethods,
      'clientAuthenticationMethods': ?clientAuthenticationMethods,
      'clientId': clientId,
      'clientRegistrationEndpoint': clientRegistrationEndpoint,
      'clientSecret': ?clientSecret,
      'defaultScope': ?defaultScope,
      'description': ?description,
      'displayName': displayName,
      'grantTypes': grantTypes,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'resourceOwnerPassword': ?resourceOwnerPassword,
      'resourceOwnerUsername': ?resourceOwnerUsername,
      'supportState': ?supportState,
      'tokenBodyParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorizationServerTokenBodyParameter>,
            List<Map<String, dynamic>>
          >(
            tokenBodyParameters,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorizationServerTokenBodyParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      authorizationEndpoint: pulumi.decodeInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      authorizationMethods: pulumi.decodeInput(
        map['authorizationMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bearerTokenSendingMethods: pulumi.decodeOptionalInput(
        map['bearerTokenSendingMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientAuthenticationMethods: pulumi.decodeOptionalInput(
        map['clientAuthenticationMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
      supportState: pulumi.decodeOptionalInput(
        map['supportState'],
        pulumi.decodeBool,
      ),
      tokenBodyParameters: pulumi.decodeOptionalInput(
        map['tokenBodyParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthorizationServerTokenBodyParameter.fromMap,
        ),
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
