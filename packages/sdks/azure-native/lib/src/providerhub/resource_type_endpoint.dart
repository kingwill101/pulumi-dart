// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_type_endpoint_dsts_configuration.dart';
import 'resource_type_endpoint_features_rule.dart';
import 'resource_type_extension.dart';
import 'token_auth_configuration.dart';

class ResourceTypeEndpoint {
  /// Api version.
  final pulumi.Input<String?>? apiVersion;

  /// The api versions.
  final pulumi.Input<List<String>?>? apiVersions;

  /// The data boundary.
  final pulumi.Input<dynamic>? dataBoundary;

  /// The dsts configuration.
  final pulumi.Input<ResourceTypeEndpointDstsConfiguration?>? dstsConfiguration;

  /// Whether the endpoint is enabled.
  final pulumi.Input<bool?>? enabled;

  /// The endpoint type.
  final pulumi.Input<dynamic>? endpointType;

  /// The endpoint uri.
  final pulumi.Input<String?>? endpointUri;

  /// The extensions.
  final pulumi.Input<List<ResourceTypeExtension>?>? extensions;

  /// The features rule.
  final pulumi.Input<ResourceTypeEndpointFeaturesRule?>? featuresRule;

  /// Resource type endpoint kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final pulumi.Input<dynamic>? kind;

  /// The locations.
  final pulumi.Input<List<String>?>? locations;

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures;

  /// The sku link.
  final pulumi.Input<String?>? skuLink;

  /// The timeout.
  final pulumi.Input<String?>? timeout;

  /// The token auth configuration.
  final pulumi.Input<TokenAuthConfiguration?>? tokenAuthConfiguration;

  /// List of zones.
  final pulumi.Input<List<String>?>? zones;

  /// Creates a new [ResourceTypeEndpoint].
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
    pulumi.Input<dynamic>? kind,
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
            ResourceTypeEndpointDstsConfiguration,
            Map<String, dynamic>
          >(dstsConfiguration, (value) => value.toMap()),
      'enabled': ?enabled,
      'endpointType': ?endpointType,
      'endpointUri': ?endpointUri,
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceTypeExtension>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceTypeExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'featuresRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeEndpointFeaturesRule,
            Map<String, dynamic>
          >(featuresRule, (value) => value.toMap()),
      'kind': ?kind,
      'locations': ?locations,
      'requiredFeatures': ?requiredFeatures,
      'skuLink': ?skuLink,
      'timeout': ?timeout,
      'tokenAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TokenAuthConfiguration,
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
        (value) => value,
      ),
      dstsConfiguration: pulumi.decodeOptionalObjectInput(
        map['dstsConfiguration'],
        ResourceTypeEndpointDstsConfiguration.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        (value) => value,
      ),
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceTypeExtension.fromMap),
      ),
      featuresRule: pulumi.decodeOptionalObjectInput(
        map['featuresRule'],
        ResourceTypeEndpointFeaturesRule.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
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
        TokenAuthConfiguration.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
