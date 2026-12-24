// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_origin_args_doc}
/// The set of arguments for Origin.
/// {@endtemplate}
/// {@macro pulumi_cdn_origin_args_doc}
class const OriginArgs({
  /// Origin is enabled for load balancing or not
  final pulumi.Input<bool?>? enabled,

  /// Name of the endpoint under the profile which is unique globally.
  required final pulumi.Input<String> endpointName,

  /// The address of the origin. Domain names, IPv4 addresses, and IPv6 addresses are supported.This should be unique across all origins in an endpoint.
  required final pulumi.Input<String> hostName,

  /// The value of the HTTP port. Must be between 1 and 65535.
  final pulumi.Input<int?>? httpPort,

  /// The value of the HTTPS port. Must be between 1 and 65535.
  final pulumi.Input<int?>? httpsPort,

  /// The host header value sent to the origin with each request. If you leave this blank, the request hostname determines this value. Azure CDN origins, such as Web Apps, Blob Storage, and Cloud Services require this host header value to match the origin hostname by default. This overrides the host header defined at Endpoint
  final pulumi.Input<String?>? originHostHeader,

  /// Name of the origin which is unique within the endpoint.
  final pulumi.Input<String?>? originName,

  /// Priority of origin in given origin group for load balancing. Higher priorities will not be used for load balancing if any lower priority origin is healthy.Must be between 1 and 5
  final pulumi.Input<int?>? priority,

  /// The Alias of the Private Link resource. Populating this optional field indicates that this origin is 'Private'
  final pulumi.Input<String?>? privateLinkAlias,

  /// A custom message to be included in the approval request to connect to the Private Link.
  final pulumi.Input<String?>? privateLinkApprovalMessage,

  /// The location of the Private Link resource. Required only if 'privateLinkResourceId' is populated
  final pulumi.Input<String?>? privateLinkLocation,

  /// The Resource Id of the Private Link resource. Populating this optional field indicates that this backend is 'Private'
  final pulumi.Input<String?>? privateLinkResourceId,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Weight of the origin in given origin group for load balancing. Must be between 1 and 1000
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'endpointName': endpointName,
      'hostName': hostName,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'originHostHeader': ?originHostHeader,
      'originName': ?originName,
      'priority': ?priority,
      'privateLinkAlias': ?privateLinkAlias,
      'privateLinkApprovalMessage': ?privateLinkApprovalMessage,
      'privateLinkLocation': ?privateLinkLocation,
      'privateLinkResourceId': ?privateLinkResourceId,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptionalInput(map['httpsPort'], pulumi.decodeInt),
      originHostHeader: pulumi.decodeOptionalInput(
        map['originHostHeader'],
        pulumi.decodeString,
      ),
      originName: pulumi.decodeOptionalInput(
        map['originName'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      privateLinkAlias: pulumi.decodeOptionalInput(
        map['privateLinkAlias'],
        pulumi.decodeString,
      ),
      privateLinkApprovalMessage: pulumi.decodeOptionalInput(
        map['privateLinkApprovalMessage'],
        pulumi.decodeString,
      ),
      privateLinkLocation: pulumi.decodeOptionalInput(
        map['privateLinkLocation'],
        pulumi.decodeString,
      ),
      privateLinkResourceId: pulumi.decodeOptionalInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
