// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deep_created_origin.dart';
import 'deep_created_origin_group.dart';
import 'endpoint_properties_update_parameters_delivery_policy.dart';
import 'endpoint_properties_update_parameters_web_application_firewall_policy_link.dart';
import 'geo_filter.dart';
import 'query_string_caching_behavior.dart';
import 'resource_reference.dart';
import 'url_signing_key.dart';

/// {@template pulumi_cdn_endpoint_args_doc}
/// The set of arguments for Endpoint.
/// {@endtemplate}
/// {@macro pulumi_cdn_endpoint_args_doc}
class EndpointArgs {
  /// List of content types on which compression applies. The value should be a valid MIME type.
  final pulumi.Input<List<String>?>? contentTypesToCompress;

  /// A reference to the origin group.
  final pulumi.Input<ResourceReference?>? defaultOriginGroup;

  /// A policy that specifies the delivery rules to be used for an endpoint.
  final pulumi.Input<EndpointPropertiesUpdateParametersDeliveryPolicy?>?
  deliveryPolicy;

  /// Name of the endpoint under the profile which is unique globally.
  final pulumi.Input<String?>? endpointName;

  /// List of rules defining the user's geo access within a CDN endpoint. Each geo filter defines an access rule to a specified path or content, e.g. block APAC for path /pictures/
  final pulumi.Input<List<GeoFilter>?>? geoFilters;

  /// Indicates whether content compression is enabled on CDN. Default value is false. If compression is enabled, content will be served as compressed if user requests for a compressed version. Content won't be compressed on CDN when requested content is smaller than 1 byte or larger than 1 MB.
  final pulumi.Input<bool?>? isCompressionEnabled;

  /// Indicates whether HTTP traffic is allowed on the endpoint. Default value is true. At least one protocol (HTTP or HTTPS) must be allowed.
  final pulumi.Input<bool?>? isHttpAllowed;

  /// Indicates whether HTTPS traffic is allowed on the endpoint. Default value is true. At least one protocol (HTTP or HTTPS) must be allowed.
  final pulumi.Input<bool?>? isHttpsAllowed;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Specifies what scenario the customer wants this CDN endpoint to optimize for, e.g. Download, Media services. With this information, CDN can apply scenario driven optimization.
  final pulumi.Input<dynamic>? optimizationType;

  /// The origin groups comprising of origins that are used for load balancing the traffic based on availability.
  final pulumi.Input<List<DeepCreatedOriginGroup>?>? originGroups;

  /// The host header value sent to the origin with each request. This property at Endpoint is only allowed when endpoint uses single origin and can be overridden by the same property specified at origin.If you leave this blank, the request hostname determines this value. Azure CDN origins, such as Web Apps, Blob Storage, and Cloud Services require this host header value to match the origin hostname by default.
  final pulumi.Input<String?>? originHostHeader;

  /// A directory path on the origin that CDN can use to retrieve content from, e.g. contoso.cloudapp.net/originpath.
  final pulumi.Input<String?>? originPath;

  /// The source of the content being delivered via CDN.
  final pulumi.Input<List<DeepCreatedOrigin>> origins;

  /// Path to a file hosted on the origin which helps accelerate delivery of the dynamic content and calculate the most optimal routes for the CDN. This is relative to the origin path. This property is only relevant when using a single origin.
  final pulumi.Input<String?>? probePath;

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  final pulumi.Input<String> profileName;

  /// Defines how CDN caches requests that include query strings. You can ignore any query strings when caching, bypass caching to prevent requests that contain query strings from being cached, or cache every request with a unique URL.
  final pulumi.Input<QueryStringCachingBehavior?>? queryStringCachingBehavior;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// List of keys used to validate the signed URL hashes.
  final pulumi.Input<List<UrlSigningKey>?>? urlSigningKeys;

  /// Defines the Web Application Firewall policy for the endpoint (if applicable)
  final pulumi.Input<
    EndpointPropertiesUpdateParametersWebApplicationFirewallPolicyLink?
  >?
  webApplicationFirewallPolicyLink;

  /// Creates a new [EndpointArgs].
  /// [contentTypesToCompress] List of content types on which compression applies. The value should be a valid MIME type.
  /// [defaultOriginGroup] A reference to the origin group.
  /// [deliveryPolicy] A policy that specifies the delivery rules to be used for an endpoint.
  /// [endpointName] Name of the endpoint under the profile which is unique globally.
  /// [geoFilters] List of rules defining the user's geo access within a CDN endpoint. Each geo filter defines an access rule to a specified path or content, e.g. block APAC for path /pictures/
  /// [isCompressionEnabled] Indicates whether content compression is enabled on CDN. Default value is false. If compression is enabled, content will be served as compressed if user requests for a compressed version. Content won't be compressed on CDN when requested content is smaller than 1 byte or larger than 1 MB.
  /// [isHttpAllowed] Indicates whether HTTP traffic is allowed on the endpoint. Default value is true. At least one protocol (HTTP or HTTPS) must be allowed.
  /// [isHttpsAllowed] Indicates whether HTTPS traffic is allowed on the endpoint. Default value is true. At least one protocol (HTTP or HTTPS) must be allowed.
  /// [location] The geo-location where the resource lives
  /// [optimizationType] Specifies what scenario the customer wants this CDN endpoint to optimize for, e.g. Download, Media services. With this information, CDN can apply scenario driven optimization.
  /// [originGroups] The origin groups comprising of origins that are used for load balancing the traffic based on availability.
  /// [originHostHeader] The host header value sent to the origin with each request. This property at Endpoint is only allowed when endpoint uses single origin and can be overridden by the same property specified at origin.If you leave this blank, the request hostname determines this value. Azure CDN origins, such as Web Apps, Blob Storage, and Cloud Services require this host header value to match the origin hostname by default.
  /// [originPath] A directory path on the origin that CDN can use to retrieve content from, e.g. contoso.cloudapp.net/originpath.
  /// [origins] The source of the content being delivered via CDN.
  /// [probePath] Path to a file hosted on the origin which helps accelerate delivery of the dynamic content and calculate the most optimal routes for the CDN. This is relative to the origin path. This property is only relevant when using a single origin.
  /// [profileName] Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  /// [queryStringCachingBehavior] Defines how CDN caches requests that include query strings. You can ignore any query strings when caching, bypass caching to prevent requests that contain query strings from being cached, or cache every request with a unique URL.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  /// [urlSigningKeys] List of keys used to validate the signed URL hashes.
  /// [webApplicationFirewallPolicyLink] Defines the Web Application Firewall policy for the endpoint (if applicable)
  new({
    this.contentTypesToCompress,
    this.defaultOriginGroup,
    this.deliveryPolicy,
    this.endpointName,
    this.geoFilters,
    this.isCompressionEnabled,
    pulumi.Input<bool?>? isHttpAllowed,
    pulumi.Input<bool?>? isHttpsAllowed,
    this.location,
    this.optimizationType,
    this.originGroups,
    this.originHostHeader,
    this.originPath,
    required this.origins,
    this.probePath,
    required this.profileName,
    pulumi.Input<QueryStringCachingBehavior?>? queryStringCachingBehavior,
    required this.resourceGroupName,
    this.tags,
    this.urlSigningKeys,
    this.webApplicationFirewallPolicyLink,
  }) : isHttpAllowed = isHttpAllowed ?? pulumi.Input.fromValue(true),
       isHttpsAllowed = isHttpsAllowed ?? pulumi.Input.fromValue(true),
       queryStringCachingBehavior =
           queryStringCachingBehavior ??
           pulumi.Input.fromValue(
             QueryStringCachingBehavior.fromValue('NotSet'),
           );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentTypesToCompress': ?contentTypesToCompress,
      'defaultOriginGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(defaultOriginGroup, (value) => value.toMap()),
      'deliveryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointPropertiesUpdateParametersDeliveryPolicy,
            Map<String, dynamic>
          >(deliveryPolicy, (value) => value.toMap()),
      'endpointName': ?endpointName,
      'geoFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GeoFilter>,
            List<Map<String, dynamic>>
          >(
            geoFilters,
            (value) => pulumi.Input.encodeList<GeoFilter, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'isCompressionEnabled': ?isCompressionEnabled,
      'isHttpAllowed': ?isHttpAllowed,
      'isHttpsAllowed': ?isHttpsAllowed,
      'location': ?location,
      'optimizationType': ?optimizationType,
      'originGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeepCreatedOriginGroup>,
            List<Map<String, dynamic>>
          >(
            originGroups,
            (value) =>
                pulumi.Input.encodeList<
                  DeepCreatedOriginGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originHostHeader': ?originHostHeader,
      'originPath': ?originPath,
      'origins':
          pulumi.Input.mapInputValue<
            List<DeepCreatedOrigin>,
            List<Map<String, dynamic>>
          >(
            origins,
            (value) =>
                pulumi.Input.encodeList<
                  DeepCreatedOrigin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'probePath': ?probePath,
      'profileName': profileName,
      'queryStringCachingBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            QueryStringCachingBehavior,
            String
          >(queryStringCachingBehavior, (value) => value.wireValue),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'urlSigningKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<UrlSigningKey>,
            List<Map<String, dynamic>>
          >(
            urlSigningKeys,
            (value) =>
                pulumi.Input.encodeList<UrlSigningKey, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'webApplicationFirewallPolicyLink':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointPropertiesUpdateParametersWebApplicationFirewallPolicyLink,
            Map<String, dynamic>
          >(webApplicationFirewallPolicyLink, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentTypesToCompress: pulumi.decodeOptionalInput(
        map['contentTypesToCompress'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultOriginGroup: pulumi.decodeOptionalObjectInput(
        map['defaultOriginGroup'],
        ResourceReference.fromMap,
      ),
      deliveryPolicy: pulumi.decodeOptionalObjectInput(
        map['deliveryPolicy'],
        EndpointPropertiesUpdateParametersDeliveryPolicy.fromMap,
      ),
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      geoFilters: pulumi.decodeOptionalInput(
        map['geoFilters'],
        (value) => pulumi.decodeObjectList(value, GeoFilter.fromMap),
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
      optimizationType: pulumi.decodeOptionalInput(
        map['optimizationType'],
        (value) => value,
      ),
      originGroups: pulumi.decodeOptionalInput(
        map['originGroups'],
        (value) =>
            pulumi.decodeObjectList(value, DeepCreatedOriginGroup.fromMap),
      ),
      originHostHeader: pulumi.decodeOptionalInput(
        map['originHostHeader'],
        pulumi.decodeString,
      ),
      originPath: pulumi.decodeOptionalInput(
        map['originPath'],
        pulumi.decodeString,
      ),
      origins: pulumi.decodeInput(
        map['origins'],
        (value) => pulumi.decodeObjectList(value, DeepCreatedOrigin.fromMap),
      ),
      probePath: pulumi.decodeOptionalInput(
        map['probePath'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      queryStringCachingBehavior: pulumi.decodeEnumOptionalInput(
        map['queryStringCachingBehavior'],
        QueryStringCachingBehavior.fromValue,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      urlSigningKeys: pulumi.decodeOptionalInput(
        map['urlSigningKeys'],
        (value) => pulumi.decodeObjectList(value, UrlSigningKey.fromMap),
      ),
      webApplicationFirewallPolicyLink: pulumi.decodeOptionalObjectInput(
        map['webApplicationFirewallPolicyLink'],
        EndpointPropertiesUpdateParametersWebApplicationFirewallPolicyLink
            .fromMap,
      ),
    );
  }
}
