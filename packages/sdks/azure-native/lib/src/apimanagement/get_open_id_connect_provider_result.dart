// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOpenIdConnectProvider.
class const GetOpenIdConnectProviderResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Client ID of developer console which is the client application.
  final String? clientId,

  /// Client Secret of developer console which is the client application.
  final String? clientSecret,

  /// User-friendly description of OpenID Connect Provider.
  final String? description,

  /// User-friendly OpenID Connect Provider name.
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Metadata endpoint URI.
  final String? metadataEndpoint,

  /// The name of the resource
  final String? name,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// If true, the Open ID Connect provider will be used in the API documentation in the developer portal. False by default if no value is provided.
  final bool? useInApiDocumentation,

  /// If true, the Open ID Connect provider may be used in the developer portal test console. True by default if no value is provided.
  final bool? useInTestConsole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'metadataEndpoint': ?metadataEndpoint,
      'name': ?name,
      'type': ?type,
      'useInApiDocumentation': ?useInApiDocumentation,
      'useInTestConsole': ?useInTestConsole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadataEndpoint: pulumi.decodeOptional(
        map['metadataEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
