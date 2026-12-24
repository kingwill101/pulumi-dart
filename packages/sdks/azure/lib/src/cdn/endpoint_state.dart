// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_delivery_rule.dart';
import 'endpoint_geo_filter.dart';
import 'endpoint_global_delivery_rule.dart';
import 'endpoint_origin.dart';

/// Input properties used for looking up and filtering Endpoint resources.
class const EndpointState({
  /// An array of strings that indicates a content types on which compression will be applied. The value for the elements should be MIME types.
  final pulumi.Input<List<String>?>? contentTypesToCompresses,

  /// Rules for the rules engine. An endpoint can contain up until 4 of those rules that consist of conditions and actions. A `deliveryRule` blocks as defined below.
  final pulumi.Input<List<EndpointDeliveryRule>?>? deliveryRules,

  /// The Fully Qualified Domain Name of the CDN Endpoint.
  final pulumi.Input<String?>? fqdn,

  /// A set of Geo Filters for this CDN Endpoint. Each `geoFilter` block supports fields documented below.
  final pulumi.Input<List<EndpointGeoFilter>?>? geoFilters,

  /// Actions that are valid for all resources regardless of any conditions. A `globalDeliveryRule` block as defined below.
  final pulumi.Input<EndpointGlobalDeliveryRule?>? globalDeliveryRule,

  /// Indicates whether compression is to be enabled.
  final pulumi.Input<bool?>? isCompressionEnabled,

  /// Specifies if http allowed. Defaults to `true`.
  final pulumi.Input<bool?>? isHttpAllowed,

  /// Specifies if https allowed. Defaults to `true`.
  final pulumi.Input<bool?>? isHttpsAllowed,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the CDN Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// What types of optimization should this CDN Endpoint optimize for? Possible values include `DynamicSiteAcceleration`, `GeneralMediaStreaming`, `GeneralWebDelivery`, `LargeFileDownload` and `VideoOnDemandMediaStreaming`.
  final pulumi.Input<String?>? optimizationType,

  /// The host header CDN provider will send along with content requests to origins.
  final pulumi.Input<String?>? originHostHeader,

  /// The path used at for origin requests.
  final pulumi.Input<String?>? originPath,

  /// The set of origins of the CDN endpoint. When multiple origins exist, the first origin will be used as primary and rest will be used as failover options. Each `origin` block supports fields documented below. Changing this forces a new resource to be created.
  final pulumi.Input<List<EndpointOrigin>?>? origins,

  /// the path to a file hosted on the origin which helps accelerate delivery of the dynamic content and calculate the most optimal routes for the CDN. This is relative to the `originPath`.
  ///
  /// &gt; **Note:** `globalDeliveryRule` and `deliveryRule` are currently only available for `Microsoft_Standard` CDN profiles.
  final pulumi.Input<String?>? probePath,

  /// The CDN Profile to which to attach the CDN Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? profileName,

  /// Sets query string caching behavior. Allowed values are `IgnoreQueryString`, `BypassCaching` and `UseQueryString`. `NotSet` value can be used for `Premium Verizon` CDN profile. Defaults to `IgnoreQueryString`.
  final pulumi.Input<String?>? querystringCachingBehaviour,

  /// The name of the resource group in which to create the CDN Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentTypesToCompresses': ?contentTypesToCompresses,
      'deliveryRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointDeliveryRule>,
            List<Map<String, dynamic>>
          >(
            deliveryRules,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDeliveryRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fqdn': ?fqdn,
      'geoFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointGeoFilter>,
            List<Map<String, dynamic>>
          >(
            geoFilters,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointGeoFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalDeliveryRule':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointGlobalDeliveryRule,
            Map<String, dynamic>
          >(globalDeliveryRule, (value) => value.toMap()),
      'isCompressionEnabled': ?isCompressionEnabled,
      'isHttpAllowed': ?isHttpAllowed,
      'isHttpsAllowed': ?isHttpsAllowed,
      'location': ?location,
      'name': ?name,
      'optimizationType': ?optimizationType,
      'originHostHeader': ?originHostHeader,
      'originPath': ?originPath,
      'origins':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointOrigin>,
            List<Map<String, dynamic>>
          >(
            origins,
            (value) =>
                pulumi.Input.encodeList<EndpointOrigin, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'probePath': ?probePath,
      'profileName': ?profileName,
      'querystringCachingBehaviour': ?querystringCachingBehaviour,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentTypesToCompresses: pulumi.decodeOptionalInput(
        map['contentTypesToCompresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deliveryRules: pulumi.decodeOptionalInput(
        map['deliveryRules'],
        (value) => pulumi.decodeObjectList(value, EndpointDeliveryRule.fromMap),
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      geoFilters: pulumi.decodeOptionalInput(
        map['geoFilters'],
        (value) => pulumi.decodeObjectList(value, EndpointGeoFilter.fromMap),
      ),
      globalDeliveryRule: pulumi.decodeOptionalObjectInput(
        map['globalDeliveryRule'],
        EndpointGlobalDeliveryRule.fromMap,
      ),
      isCompressionEnabled: pulumi.decodeOptionalInput(
        map['isCompressionEnabled'],
        pulumi.decodeBool,
      ),
      isHttpAllowed: pulumi.decodeOptionalInput(
        map['isHttpAllowed'],
        pulumi.decodeBool,
      ),
      isHttpsAllowed: pulumi.decodeOptionalInput(
        map['isHttpsAllowed'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      optimizationType: pulumi.decodeOptionalInput(
        map['optimizationType'],
        pulumi.decodeString,
      ),
      originHostHeader: pulumi.decodeOptionalInput(
        map['originHostHeader'],
        pulumi.decodeString,
      ),
      originPath: pulumi.decodeOptionalInput(
        map['originPath'],
        pulumi.decodeString,
      ),
      origins: pulumi.decodeOptionalInput(
        map['origins'],
        (value) => pulumi.decodeObjectList(value, EndpointOrigin.fromMap),
      ),
      probePath: pulumi.decodeOptionalInput(
        map['probePath'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
        pulumi.decodeString,
      ),
      querystringCachingBehaviour: pulumi.decodeOptionalInput(
        map['querystringCachingBehaviour'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
