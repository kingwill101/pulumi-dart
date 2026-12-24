// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_target_information_response.dart';

/// Option B configuration to be used for Management VPN.
class const FabricOptionBPropertiesResponse({
  /// Route Targets to be applied for outgoing routes from CE. This is for backward compatibility.
  final pulumi.Input<List<String>?>? exportRouteTargets,

  /// Route Targets to be applied for incoming routes into CE. This is for backward compatibility.
  final pulumi.Input<List<String>?>? importRouteTargets,

  /// Route Targets to be applied.
  final pulumi.Input<RouteTargetInformationResponse?>? routeTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportRouteTargets': ?exportRouteTargets,
      'importRouteTargets': ?importRouteTargets,
      'routeTargets':
          ?pulumi.Input.mapOptionalInputValue<
            RouteTargetInformationResponse,
            Map<String, dynamic>
          >(routeTargets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportRouteTargets: pulumi.decodeOptionalInput(
        map['exportRouteTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      importRouteTargets: pulumi.decodeOptionalInput(
        map['importRouteTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeTargets: pulumi.decodeOptionalObjectInput(
        map['routeTargets'],
        RouteTargetInformationResponse.fromMap,
      ),
    );
  }
}
