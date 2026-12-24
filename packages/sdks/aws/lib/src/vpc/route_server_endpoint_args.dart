// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_server_endpoint_timeouts.dart';

/// {@template pulumi_vpc_route_server_endpoint_route_server_endpoint_args_doc}
/// The set of arguments for RouteServerEndpoint.
/// {@endtemplate}
/// {@macro pulumi_vpc_route_server_endpoint_route_server_endpoint_args_doc}
class const RouteServerEndpointArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the route server for which to create an endpoint.
  required final pulumi.Input<String> routeServerId,

  /// ID of the subnet in which to create the route server endpoint.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> subnetId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<RouteServerEndpointTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'routeServerId': routeServerId,
      'subnetId': subnetId,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RouteServerEndpointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeServerId: pulumi.decodeInput(
        map['routeServerId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RouteServerEndpointTimeouts.fromMap,
      ),
    );
  }
}
