// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_route_cache.dart';

/// {@template pulumi_cdn_frontdoor_route_frontdoor_route_args_doc}
/// The set of arguments for FrontdoorRoute.
/// {@endtemplate}
/// {@macro pulumi_cdn_frontdoor_route_frontdoor_route_args_doc}
class const FrontdoorRouteArgs({
  /// A `cache` block as defined below.
  ///
  /// &gt; **Note:** To disable caching, do not provide the `cache` block in the configuration file.
  final pulumi.Input<FrontdoorRouteCache?>? cache,

  /// The IDs of the Front Door Custom Domains which are associated with this Front Door Route.
  final pulumi.Input<List<String>?>? cdnFrontdoorCustomDomainIds,

  /// The resource ID of the Front Door Endpoint where this Front Door Route should exist. Changing this forces a new Front Door Route to be created.
  required final pulumi.Input<String> cdnFrontdoorEndpointId,

  /// The resource ID of the Front Door Origin Group where this Front Door Route should be created.
  required final pulumi.Input<String> cdnFrontdoorOriginGroupId,

  /// One or more Front Door Origin resource IDs for this Front Door Route.
  ///
  /// &gt; **Note:** The `cdnFrontdoorOriginIds` field is not transmitted to the Azure API; it is used exclusively by Terraform to determine correct resource provisioning and destruction order. If this field is omitted, a `dependsOn` meta-argument referencing the corresponding `azure.cdn.FrontdoorOrigin` resource(s) is required. When importing an existing `azure.cdn.FrontdoorRoute resource`, you must manually add either the `cdnFrontdoorOriginIds` field or the `dependsOn` meta-argument to the configuration post-import.
  final pulumi.Input<List<String>?>? cdnFrontdoorOriginIds,

  /// A directory path on the Front Door Origin that can be used to retrieve content (e.g. `contoso.cloudapp.net/originpath`).
  final pulumi.Input<String?>? cdnFrontdoorOriginPath,

  /// A list of the Front Door Rule Set IDs which should be assigned to this Front Door Route.
  final pulumi.Input<List<String>?>? cdnFrontdoorRuleSetIds,

  /// Is this Front Door Route enabled? Possible values are `true` or `false`. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The Protocol that will be use when forwarding traffic to backends. Possible values are `HttpOnly`, `HttpsOnly` or `MatchRequest`. Defaults to `MatchRequest`.
  final pulumi.Input<String?>? forwardingProtocol,

  /// Automatically redirect HTTP traffic to HTTPS traffic? Possible values are `true` or `false`. Defaults to `true`.
  ///
  /// &gt; **Note:** The `httpsRedirectEnabled` rule is the first rule that will be executed.
  final pulumi.Input<bool?>? httpsRedirectEnabled,

  /// Should this Front Door Route be linked to the default endpoint? Possible values include `true` or `false`. Defaults to `true`.
  final pulumi.Input<bool?>? linkToDefaultDomain,

  /// The name which should be used for this Front Door Route. Valid values must begin with a letter or number, end with a letter or number and may only contain letters, numbers and hyphens with a maximum length of 90 characters. Changing this forces a new Front Door Route to be created.
  final pulumi.Input<String?>? name,

  /// The route patterns of the rule.
  required final pulumi.Input<List<String>> patternsToMatches,

  /// One or more Protocols supported by this Front Door Route. Possible values are `Http` or `Https`.
  ///
  /// &gt; **Note:** If `httpsRedirectEnabled` is set to `true` the `supportedProtocols` field must contain both `Http` and `Https` values.
  required final pulumi.Input<List<String>> supportedProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorRouteCache,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'cdnFrontdoorCustomDomainIds': ?cdnFrontdoorCustomDomainIds,
      'cdnFrontdoorEndpointId': cdnFrontdoorEndpointId,
      'cdnFrontdoorOriginGroupId': cdnFrontdoorOriginGroupId,
      'cdnFrontdoorOriginIds': ?cdnFrontdoorOriginIds,
      'cdnFrontdoorOriginPath': ?cdnFrontdoorOriginPath,
      'cdnFrontdoorRuleSetIds': ?cdnFrontdoorRuleSetIds,
      'enabled': ?enabled,
      'forwardingProtocol': ?forwardingProtocol,
      'httpsRedirectEnabled': ?httpsRedirectEnabled,
      'linkToDefaultDomain': ?linkToDefaultDomain,
      'name': ?name,
      'patternsToMatches': patternsToMatches,
      'supportedProtocols': supportedProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        FrontdoorRouteCache.fromMap,
      ),
      cdnFrontdoorCustomDomainIds: pulumi.decodeOptionalInput(
        map['cdnFrontdoorCustomDomainIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cdnFrontdoorEndpointId: pulumi.decodeInput(
        map['cdnFrontdoorEndpointId'],
        pulumi.decodeString,
      ),
      cdnFrontdoorOriginGroupId: pulumi.decodeInput(
        map['cdnFrontdoorOriginGroupId'],
        pulumi.decodeString,
      ),
      cdnFrontdoorOriginIds: pulumi.decodeOptionalInput(
        map['cdnFrontdoorOriginIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cdnFrontdoorOriginPath: pulumi.decodeOptionalInput(
        map['cdnFrontdoorOriginPath'],
        pulumi.decodeString,
      ),
      cdnFrontdoorRuleSetIds: pulumi.decodeOptionalInput(
        map['cdnFrontdoorRuleSetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      forwardingProtocol: pulumi.decodeOptionalInput(
        map['forwardingProtocol'],
        pulumi.decodeString,
      ),
      httpsRedirectEnabled: pulumi.decodeOptionalInput(
        map['httpsRedirectEnabled'],
        pulumi.decodeBool,
      ),
      linkToDefaultDomain: pulumi.decodeOptionalInput(
        map['linkToDefaultDomain'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      patternsToMatches: pulumi.decodeInput(
        map['patternsToMatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedProtocols: pulumi.decodeInput(
        map['supportedProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
