// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_type_endpoint_dsts_configuration_response.dart';
import 'resource_type_endpoint_features_rule_response.dart';
import 'resource_type_extension_response.dart';
import 'token_auth_configuration_response.dart';

class ResourceTypeEndpointResponse {
  /// Api version.
  final pulumi.Input<String?>? apiVersion;

  /// The api versions.
  final pulumi.Input<List<String>?>? apiVersions;

  /// The data boundary.
  final pulumi.Input<String?>? dataBoundary;

  /// The dsts configuration.
  final pulumi.Input<ResourceTypeEndpointDstsConfigurationResponse?>?
  dstsConfiguration;

  /// Whether the endpoint is enabled.
  final pulumi.Input<bool?>? enabled;

  /// The endpoint type.
  final pulumi.Input<String?>? endpointType;

  /// The endpoint uri.
  final pulumi.Input<String?>? endpointUri;

  /// The extensions.
  final pulumi.Input<List<ResourceTypeExtensionResponse>?>? extensions;

  /// The features rule.
  final pulumi.Input<ResourceTypeEndpointFeaturesRuleResponse?>? featuresRule;

  /// Resource type endpoint kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final pulumi.Input<String?>? kind;

  /// The locations.
  final pulumi.Input<List<String>?>? locations;

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures;

  /// The sku link.
  final pulumi.Input<String?>? skuLink;

  /// The timeout.
  final pulumi.Input<String?>? timeout;

  /// The token auth configuration.
  final pulumi.Input<TokenAuthConfigurationResponse?>? tokenAuthConfiguration;

  /// List of zones.
  final pulumi.Input<List<String>?>? zones;

  /// Creates a new [ResourceTypeEndpointResponse].
  /// [apiVersion] Api version.
  /// [apiVersions] The api versions.
  /// [dataBoundary] The data boundary.
  /// [dstsConfiguration] The dsts configuration.
  /// [enabled] Whether the endpoint is enabled.
  /// [endpointType] The endpoint type.
  /// [endpointUri] The endpoint uri.
  /// [extensions] The extensions.
  /// [featuresRule] The features rule.
  /// [kind] Resource type endpoint kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  /// [locations] The locations.
  /// [requiredFeatures] The required features.
  /// [skuLink] The sku link.
  /// [timeout] The timeout.
  /// [tokenAuthConfiguration] The token auth configuration.
  /// [zones] List of zones.
  new({
    this.apiVersion,
    this.apiVersions,
    this.dataBoundary,
    this.dstsConfiguration,
    this.enabled,
    this.endpointType,
    this.endpointUri,
    this.extensions,
    this.featuresRule,
    pulumi.Input<String?>? kind,
    this.locations,
    this.requiredFeatures,
    this.skuLink,
    this.timeout,
    this.tokenAuthConfiguration,
    this.zones,
  }) : kind = kind ?? pulumi.Input.fromValue('Managed');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'apiVersions': ?apiVersions,
      'dataBoundary': ?dataBoundary,
      'dstsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeEndpointDstsConfigurationResponse,
            Map<String, dynamic>
          >(dstsConfiguration, (value) => value.toMap()),
      'enabled': ?enabled,
      'endpointType': ?endpointType,
      'endpointUri': ?endpointUri,
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceTypeExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceTypeExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'featuresRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeEndpointFeaturesRuleResponse,
            Map<String, dynamic>
          >(featuresRule, (value) => value.toMap()),
      'kind': ?kind,
      'locations': ?locations,
      'requiredFeatures': ?requiredFeatures,
      'skuLink': ?skuLink,
      'timeout': ?timeout,
      'tokenAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TokenAuthConfigurationResponse,
            Map<String, dynamic>
          >(tokenAuthConfiguration, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      apiVersions: pulumi.decodeOptionalInput(
        map['apiVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataBoundary: pulumi.decodeOptionalInput(
        map['dataBoundary'],
        pulumi.decodeString,
      ),
      dstsConfiguration: pulumi.decodeOptionalObjectInput(
        map['dstsConfiguration'],
        ResourceTypeEndpointDstsConfigurationResponse.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceTypeExtensionResponse.fromMap,
        ),
      ),
      featuresRule: pulumi.decodeOptionalObjectInput(
        map['featuresRule'],
        ResourceTypeEndpointFeaturesRuleResponse.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skuLink: pulumi.decodeOptionalInput(map['skuLink'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      tokenAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['tokenAuthConfiguration'],
        TokenAuthConfigurationResponse.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
