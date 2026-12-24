// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_open_id_connect_provider_args_doc}
/// The set of arguments for OpenIdConnectProvider.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_open_id_connect_provider_args_doc}
class const OpenIdConnectProviderArgs({
  /// Client ID of developer console which is the client application.
  required final pulumi.Input<String> clientId,

  /// Client Secret of developer console which is the client application.
  final pulumi.Input<String?>? clientSecret,

  /// User-friendly description of OpenID Connect Provider.
  final pulumi.Input<String?>? description,

  /// User-friendly OpenID Connect Provider name.
  required final pulumi.Input<String> displayName,

  /// Metadata endpoint URI.
  required final pulumi.Input<String> metadataEndpoint,

  /// Identifier of the OpenID Connect Provider.
  final pulumi.Input<String?>? opid,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// If true, the Open ID Connect provider will be used in the API documentation in the developer portal. False by default if no value is provided.
  final pulumi.Input<bool?>? useInApiDocumentation,

  /// If true, the Open ID Connect provider may be used in the developer portal test console. True by default if no value is provided.
  final pulumi.Input<bool?>? useInTestConsole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'description': ?description,
      'displayName': displayName,
      'metadataEndpoint': metadataEndpoint,
      'opid': ?opid,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'useInApiDocumentation': ?useInApiDocumentation,
      'useInTestConsole': ?useInTestConsole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      metadataEndpoint: pulumi.decodeInput(
        map['metadataEndpoint'],
        pulumi.decodeString,
      ),
      opid: pulumi.decodeOptionalInput(map['opid'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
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
