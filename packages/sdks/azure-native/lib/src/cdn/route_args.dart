// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activated_resource_reference.dart';
import 'afd_route_cache_configuration.dart';
import 'resource_reference.dart';

/// {@template pulumi_cdn_route_args_doc}
/// The set of arguments for Route.
/// {@endtemplate}
/// {@macro pulumi_cdn_route_args_doc}
class RouteArgs {
  /// The caching configuration for this route. To disable caching, do not provide a cacheConfiguration object.
  final pulumi.Input<AfdRouteCacheConfiguration?>? cacheConfiguration;

  /// Domains referenced by this endpoint.
  final pulumi.Input<List<ActivatedResourceReference>?>? customDomains;

  /// Whether to enable use of this rule. Permitted values are 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? enabledState;

  /// Name of the endpoint under the profile which is unique globally.
  final pulumi.Input<String> endpointName;

  /// Protocol this rule will use when forwarding traffic to backends.
  final pulumi.Input<dynamic>? forwardingProtocol;

  /// Whether to automatically redirect HTTP traffic to HTTPS traffic. Note that this is a easy way to set up this rule and it will be the first rule that gets executed.
  final pulumi.Input<dynamic>? httpsRedirect;

  /// whether this route will be linked to the default endpoint domain.
  final pulumi.Input<dynamic>? linkToDefaultDomain;

  /// A reference to the origin group.
  final pulumi.Input<ResourceReference?>? originGroup;

  /// A directory path on the origin that AzureFrontDoor can use to retrieve content from, e.g. contoso.cloudapp.net/originpath.
  final pulumi.Input<String?>? originPath;

  /// The route patterns of the rule.
  final pulumi.Input<List<String>?>? patternsToMatch;

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  final pulumi.Input<String> profileName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Name of the routing rule.
  final pulumi.Input<String?>? routeName;

  /// rule sets referenced by this endpoint.
  final pulumi.Input<List<ResourceReference>?>? ruleSets;

  /// List of supported protocols for this route.
  final pulumi.Input<List<dynamic>?>? supportedProtocols;

  /// Creates a new [RouteArgs].
  /// [cacheConfiguration] The caching configuration for this route. To disable caching, do not provide a cacheConfiguration object.
  /// [customDomains] Domains referenced by this endpoint.
  /// [enabledState] Whether to enable use of this rule. Permitted values are 'Enabled' or 'Disabled'
  /// [endpointName] Name of the endpoint under the profile which is unique globally.
  /// [forwardingProtocol] Protocol this rule will use when forwarding traffic to backends.
  /// [httpsRedirect] Whether to automatically redirect HTTP traffic to HTTPS traffic. Note that this is a easy way to set up this rule and it will be the first rule that gets executed.
  /// [linkToDefaultDomain] whether this route will be linked to the default endpoint domain.
  /// [originGroup] A reference to the origin group.
  /// [originPath] A directory path on the origin that AzureFrontDoor can use to retrieve content from, e.g. contoso.cloudapp.net/originpath.
  /// [patternsToMatch] The route patterns of the rule.
  /// [profileName] Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [routeName] Name of the routing rule.
  /// [ruleSets] rule sets referenced by this endpoint.
  /// [supportedProtocols] List of supported protocols for this route.
  new({
    this.cacheConfiguration,
    this.customDomains,
    this.enabledState,
    required this.endpointName,
    pulumi.Input<dynamic>? forwardingProtocol,
    pulumi.Input<dynamic>? httpsRedirect,
    pulumi.Input<dynamic>? linkToDefaultDomain,
    this.originGroup,
    this.originPath,
    this.patternsToMatch,
    required this.profileName,
    required this.resourceGroupName,
    this.routeName,
    this.ruleSets,
    this.supportedProtocols,
  }) : forwardingProtocol =
           forwardingProtocol ?? pulumi.Input.fromValue('MatchRequest'),
       httpsRedirect = httpsRedirect ?? pulumi.Input.fromValue('Disabled'),
       linkToDefaultDomain =
           linkToDefaultDomain ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AfdRouteCacheConfiguration,
            Map<String, dynamic>
          >(cacheConfiguration, (value) => value.toMap()),
      'customDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivatedResourceReference>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<
                  ActivatedResourceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabledState': ?enabledState,
      'endpointName': endpointName,
      'forwardingProtocol': ?forwardingProtocol,
      'httpsRedirect': ?httpsRedirect,
      'linkToDefaultDomain': ?linkToDefaultDomain,
      'originGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(originGroup, (value) => value.toMap()),
      'originPath': ?originPath,
      'patternsToMatch': ?patternsToMatch,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'routeName': ?routeName,
      'ruleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReference>,
            List<Map<String, dynamic>>
          >(
            ruleSets,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportedProtocols': ?supportedProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheConfiguration: pulumi.decodeOptionalObjectInput(
        map['cacheConfiguration'],
        AfdRouteCacheConfiguration.fromMap,
      ),
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) =>
            pulumi.decodeObjectList(value, ActivatedResourceReference.fromMap),
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      forwardingProtocol: pulumi.decodeOptionalInput(
        map['forwardingProtocol'],
        (value) => value,
      ),
      httpsRedirect: pulumi.decodeOptionalInput(
        map['httpsRedirect'],
        (value) => value,
      ),
      linkToDefaultDomain: pulumi.decodeOptionalInput(
        map['linkToDefaultDomain'],
        (value) => value,
      ),
      originGroup: pulumi.decodeOptionalObjectInput(
        map['originGroup'],
        ResourceReference.fromMap,
      ),
      originPath: pulumi.decodeOptionalInput(
        map['originPath'],
        pulumi.decodeString,
      ),
      patternsToMatch: pulumi.decodeOptionalInput(
        map['patternsToMatch'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeName: pulumi.decodeOptionalInput(
        map['routeName'],
        pulumi.decodeString,
      ),
      ruleSets: pulumi.decodeOptionalInput(
        map['ruleSets'],
        (value) => pulumi.decodeObjectList(value, ResourceReference.fromMap),
      ),
      supportedProtocols: pulumi.decodeOptionalInput(
        map['supportedProtocols'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
