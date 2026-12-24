// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_body_parameter_contract_response.dart';

/// Result data returned by getAuthorizationServer.
class const GetAuthorizationServerResult({
  /// OAuth authorization endpoint. See http://tools.ietf.org/html/rfc6749#section-3.2.
  final String? authorizationEndpoint,

  /// HTTP verbs supported by the authorization endpoint. GET must be always present. POST is optional.
  final List<String>? authorizationMethods,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the mechanism by which access token is passed to the API.
  final List<String>? bearerTokenSendingMethods,

  /// Method of authentication supported by the token endpoint of this authorization server. Possible values are Basic and/or Body. When Body is specified, client credentials and other parameters are passed within the request body in the application/x-www-form-urlencoded format.
  final List<String>? clientAuthenticationMethod,

  /// Client or app id registered with this authorization server.
  final String? clientId,

  /// Optional reference to a page where client or app registration for this authorization server is performed. Contains absolute URL to entity being referenced.
  final String? clientRegistrationEndpoint,

  /// Client or app secret registered with this authorization server. This property will not be filled on 'GET' operations! Use '/listSecrets' POST request to get the value.
  final String? clientSecret,

  /// Access token scope that is going to be requested by default. Can be overridden at the API level. Should be provided in the form of a string containing space-delimited values.
  final String? defaultScope,

  /// Description of the authorization server. Can contain HTML formatting tags.
  final String? description,

  /// User-friendly authorization server name.
  final String? displayName,

  /// Form of an authorization grant, which the client uses to request the access token.
  final List<String>? grantTypes,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Can be optionally specified when resource owner password grant type is supported by this authorization server. Default resource owner password.
  final String? resourceOwnerPassword,

  /// Can be optionally specified when resource owner password grant type is supported by this authorization server. Default resource owner username.
  final String? resourceOwnerUsername,

  /// If true, authorization server will include state parameter from the authorization request to its response. Client may use state parameter to raise protocol security.
  final bool? supportState,

  /// Additional parameters required by the token endpoint of this authorization server represented as an array of JSON objects with name and value string properties, i.e. {"name" : "name value", "value": "a value"}.
  final List<TokenBodyParameterContractResponse>? tokenBodyParameters,

  /// OAuth token endpoint. Contains absolute URI to entity being referenced.
  final String? tokenEndpoint,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// If true, the authorization server will be used in the API documentation in the developer portal. False by default if no value is provided.
  final bool? useInApiDocumentation,

  /// If true, the authorization server may be used in the developer portal test console. True by default if no value is provided.
  final bool? useInTestConsole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationEndpoint': ?authorizationEndpoint,
      'authorizationMethods': ?authorizationMethods,
      'azureApiVersion': ?azureApiVersion,
      'bearerTokenSendingMethods': ?bearerTokenSendingMethods,
      'clientAuthenticationMethod': ?clientAuthenticationMethod,
      'clientId': ?clientId,
      'clientRegistrationEndpoint': ?clientRegistrationEndpoint,
      'clientSecret': ?clientSecret,
      'defaultScope': ?defaultScope,
      'description': ?description,
      'displayName': ?displayName,
      'grantTypes': ?grantTypes,
      'id': ?id,
      'name': ?name,
      'resourceOwnerPassword': ?resourceOwnerPassword,
      'resourceOwnerUsername': ?resourceOwnerUsername,
      'supportState': ?supportState,
      'tokenBodyParameters': ?switch (tokenBodyParameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TokenBodyParameterContractResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tokenEndpoint': ?tokenEndpoint,
      'type': ?type,
      'useInApiDocumentation': ?useInApiDocumentation,
      'useInTestConsole': ?useInTestConsole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationEndpoint: pulumi.decodeOptional(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      authorizationMethods: pulumi.decodeOptional(
        map['authorizationMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bearerTokenSendingMethods: pulumi.decodeOptional(
        map['bearerTokenSendingMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientAuthenticationMethod: pulumi.decodeOptional(
        map['clientAuthenticationMethod'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      clientRegistrationEndpoint: pulumi.decodeOptional(
        map['clientRegistrationEndpoint'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      defaultScope: pulumi.decodeOptional(
        map['defaultScope'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      grantTypes: pulumi.decodeOptional(
        map['grantTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceOwnerPassword: pulumi.decodeOptional(
        map['resourceOwnerPassword'],
        pulumi.decodeString,
      ),
      resourceOwnerUsername: pulumi.decodeOptional(
        map['resourceOwnerUsername'],
        pulumi.decodeString,
      ),
      supportState: pulumi.decodeOptional(
        map['supportState'],
        pulumi.decodeBool,
      ),
      tokenBodyParameters: pulumi.decodeOptional(
        map['tokenBodyParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          TokenBodyParameterContractResponse.fromMap,
        ),
      ),
      tokenEndpoint: pulumi.decodeOptional(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useInApiDocumentation: pulumi.decodeOptional(
        map['useInApiDocumentation'],
        pulumi.decodeBool,
      ),
      useInTestConsole: pulumi.decodeOptional(
        map['useInTestConsole'],
        pulumi.decodeBool,
      ),
    );
  }
}
