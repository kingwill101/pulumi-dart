// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The main origin of CDN content which is added when creating a CDN endpoint.
class const DeepCreatedOriginResponse({
  /// Origin is enabled for load balancing or not. By default, origin is always enabled.
  final pulumi.Input<bool?>? enabled,

  /// The address of the origin. It can be a domain name, IPv4 address, or IPv6 address. This should be unique across all origins in an endpoint.
  required final pulumi.Input<String> hostName,

  /// The value of the HTTP port. Must be between 1 and 65535.
  final pulumi.Input<int?>? httpPort,

  /// The value of the HTTPS port. Must be between 1 and 65535.
  final pulumi.Input<int?>? httpsPort,

  /// Origin name which must be unique within the endpoint.
  required final pulumi.Input<String> name,

  /// The host header value sent to the origin with each request. If you leave this blank, the request hostname determines this value. Azure CDN origins, such as Web Apps, Blob Storage, and Cloud Services require this host header value to match the origin hostname by default.
  final pulumi.Input<String?>? originHostHeader,

  /// Priority of origin in given origin group for load balancing. Higher priorities will not be used for load balancing if any lower priority origin is healthy.Must be between 1 and 5.
  final pulumi.Input<int?>? priority,

  /// The approval status for the connection to the Private Link
  required final pulumi.Input<String> privateEndpointStatus,

  /// The Alias of the Private Link resource. Populating this optional field indicates that this origin is 'Private'
  final pulumi.Input<String?>? privateLinkAlias,

  /// A custom message to be included in the approval request to connect to the Private Link.
  final pulumi.Input<String?>? privateLinkApprovalMessage,

  /// The location of the Private Link resource. Required only if 'privateLinkResourceId' is populated
  final pulumi.Input<String?>? privateLinkLocation,

  /// The Resource Id of the Private Link resource. Populating this optional field indicates that this backend is 'Private'
  final pulumi.Input<String?>? privateLinkResourceId,

  /// Weight of the origin in given origin group for load balancing. Must be between 1 and 1000
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'hostName': hostName,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'name': name,
      'originHostHeader': ?originHostHeader,
      'priority': ?priority,
      'privateEndpointStatus': privateEndpointStatus,
      'privateLinkAlias': ?privateLinkAlias,
      'privateLinkApprovalMessage': ?privateLinkApprovalMessage,
      'privateLinkLocation': ?privateLinkLocation,
      'privateLinkResourceId': ?privateLinkResourceId,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptionalInput(map['httpsPort'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      originHostHeader: pulumi.decodeOptionalInput(
        map['originHostHeader'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      privateEndpointStatus: pulumi.decodeInput(
        map['privateEndpointStatus'],
        pulumi.decodeString,
      ),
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
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
