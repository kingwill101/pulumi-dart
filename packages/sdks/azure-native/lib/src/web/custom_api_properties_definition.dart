// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_resource_backend_service.dart';
import 'api_resource_definitions.dart';
import 'connection_parameter.dart';
import 'wsdl_definition.dart';

/// Custom API properties
class const CustomApiPropertiesDefinition({
  /// API Definitions
  final pulumi.Input<ApiResourceDefinitions?>? apiDefinitions,

  /// The API type
  final pulumi.Input<dynamic>? apiType,

  /// The API backend service
  final pulumi.Input<ApiResourceBackendService?>? backendService,

  /// Brand color
  final pulumi.Input<String?>? brandColor,

  /// The custom API capabilities
  final pulumi.Input<List<String>?>? capabilities,

  /// Connection parameters
  final pulumi.Input<Map<String, ConnectionParameter>?>? connectionParameters,

  /// The custom API description
  final pulumi.Input<String?>? description,

  /// The display name
  final pulumi.Input<String?>? displayName,

  /// The icon URI
  final pulumi.Input<String?>? iconUri,

  /// Runtime URLs
  final pulumi.Input<List<String>?>? runtimeUrls,

  /// The JSON representation of the swagger
  final pulumi.Input<dynamic>? swagger,

  /// The WSDL definition
  final pulumi.Input<WsdlDefinition?>? wsdlDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            ApiResourceDefinitions,
            Map<String, dynamic>
          >(apiDefinitions, (value) => value.toMap()),
      'apiType': ?apiType,
      'backendService':
          ?pulumi.Input.mapOptionalInputValue<
            ApiResourceBackendService,
            Map<String, dynamic>
          >(backendService, (value) => value.toMap()),
      'brandColor': ?brandColor,
      'capabilities': ?capabilities,
      'connectionParameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ConnectionParameter>,
            Map<String, Map<String, dynamic>>
          >(
            connectionParameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ConnectionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'displayName': ?displayName,
      'iconUri': ?iconUri,
      'runtimeUrls': ?runtimeUrls,
      'swagger': ?swagger,
      'wsdlDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            WsdlDefinition,
            Map<String, dynamic>
          >(wsdlDefinition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiDefinitions: pulumi.decodeOptionalObjectInput(
        map['apiDefinitions'],
        ApiResourceDefinitions.fromMap,
      ),
      apiType: pulumi.decodeOptionalInput(map['apiType'], (value) => value),
      backendService: pulumi.decodeOptionalObjectInput(
        map['backendService'],
        ApiResourceBackendService.fromMap,
      ),
      brandColor: pulumi.decodeOptionalInput(
        map['brandColor'],
        pulumi.decodeString,
      ),
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionParameters: pulumi.decodeOptionalInput(
        map['connectionParameters'],
        (value) => pulumi.decodeObjectMap(value, ConnectionParameter.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      iconUri: pulumi.decodeOptionalInput(map['iconUri'], pulumi.decodeString),
      runtimeUrls: pulumi.decodeOptionalInput(
        map['runtimeUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      swagger: pulumi.decodeOptionalInput(map['swagger'], (value) => value),
      wsdlDefinition: pulumi.decodeOptionalObjectInput(
        map['wsdlDefinition'],
        WsdlDefinition.fromMap,
      ),
    );
  }
}
