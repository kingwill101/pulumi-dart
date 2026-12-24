// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_origin_private_link.dart';

/// {@template pulumi_cdn_frontdoor_origin_frontdoor_origin_args_doc}
/// The set of arguments for FrontdoorOrigin.
/// {@endtemplate}
/// {@macro pulumi_cdn_frontdoor_origin_frontdoor_origin_args_doc}
class const FrontdoorOriginArgs({
  /// The ID of the Front Door Origin Group within which this Front Door Origin should exist. Changing this forces a new Front Door Origin to be created.
  required final pulumi.Input<String> cdnFrontdoorOriginGroupId,

  /// Specifies whether certificate name checks are enabled for this origin.
  required final pulumi.Input<bool> certificateNameCheckEnabled,

  /// Should the origin be enabled? Possible values are `true` or `false`. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The IPv4 address, IPv6 address or Domain name of the Origin.
  ///
  /// &gt; **Note:** This must be unique across all Front Door Origins within a Front Door Endpoint.
  required final pulumi.Input<String> hostName,

  /// The value of the HTTP port. Must be between `1` and `65535`. Defaults to `80`.
  final pulumi.Input<int?>? httpPort,

  /// The value of the HTTPS port. Must be between `1` and `65535`. Defaults to `443`.
  final pulumi.Input<int?>? httpsPort,

  /// The name which should be used for this Front Door Origin. Changing this forces a new Front Door Origin to be created.
  final pulumi.Input<String?>? name,

  /// The host header value (an IPv4 address, IPv6 address or Domain name) which is sent to the origin with each request. If unspecified the hostname from the request will be used.
  ///
  /// &gt; **Note:** Azure Front Door Origins, such as Web Apps, Blob Storage, and Cloud Services require this host header value to match the origin's hostname. This field's value overrides the host header defined in the Front Door Endpoint. For more information on how to properly set the origin host header value please see the [product documentation](https://docs.microsoft.com/azure/frontdoor/origin?pivots=front-door-standard-premium#origin-host-header).
  final pulumi.Input<String?>? originHostHeader,

  /// Priority of origin in given origin group for load balancing. Higher priorities will not be used for load balancing if any lower priority origin is healthy. Must be between `1` and `5` (inclusive). Defaults to `1`.
  final pulumi.Input<int?>? priority,

  /// A `privateLink` block as defined below.
  ///
  /// &gt; **Note:** Private Link requires that the Front Door Profile this Origin is hosted within is using the SKU `Premium_AzureFrontDoor` and that the `certificateNameCheckEnabled` field is set to `true`.
  final pulumi.Input<FrontdoorOriginPrivateLink?>? privateLink,

  /// The weight of the origin in a given origin group for load balancing. Must be between `1` and `1000`. Defaults to `500`.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorOriginGroupId': cdnFrontdoorOriginGroupId,
      'certificateNameCheckEnabled': certificateNameCheckEnabled,
      'enabled': ?enabled,
      'hostName': hostName,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'name': ?name,
      'originHostHeader': ?originHostHeader,
      'priority': ?priority,
      'privateLink':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorOriginPrivateLink,
            Map<String, dynamic>
          >(privateLink, (value) => value.toMap()),
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorOriginGroupId: pulumi.decodeInput(
        map['cdnFrontdoorOriginGroupId'],
        pulumi.decodeString,
      ),
      certificateNameCheckEnabled: pulumi.decodeInput(
        map['certificateNameCheckEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptionalInput(map['httpsPort'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      originHostHeader: pulumi.decodeOptionalInput(
        map['originHostHeader'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      privateLink: pulumi.decodeOptionalObjectInput(
        map['privateLink'],
        FrontdoorOriginPrivateLink.fromMap,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
