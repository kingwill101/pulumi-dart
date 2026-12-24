// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_provider_endpoint_features_rule_response.dart';

class const ResourceProviderEndpointResponse({
  /// The api versions.
  final pulumi.Input<List<String>?>? apiVersions,

  /// Whether the endpoint is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The endpoint type.
  final pulumi.Input<String?>? endpointType,

  /// The endpoint uri.
  final pulumi.Input<String?>? endpointUri,

  /// The feature rules.
  final pulumi.Input<ResourceProviderEndpointFeaturesRuleResponse?>?
  featuresRule,

  /// The locations.
  final pulumi.Input<List<String>?>? locations,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,

  /// The sku link.
  final pulumi.Input<String?>? skuLink,

  /// The timeout.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersions': ?apiVersions,
      'enabled': ?enabled,
      'endpointType': ?endpointType,
      'endpointUri': ?endpointUri,
      'featuresRule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderEndpointFeaturesRuleResponse,
            Map<String, dynamic>
          >(featuresRule, (value) => value.toMap()),
      'locations': ?locations,
      'requiredFeatures': ?requiredFeatures,
      'skuLink': ?skuLink,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersions: pulumi.decodeOptionalInput(
        map['apiVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      featuresRule: pulumi.decodeOptionalObjectInput(
        map['featuresRule'],
        ResourceProviderEndpointFeaturesRuleResponse.fromMap,
      ),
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
    );
  }
}
